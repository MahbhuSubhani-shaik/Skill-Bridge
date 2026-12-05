import { LightningElement, wire } from "lwc";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import getStudents from "@salesforce/apex/ApplicationService.getStudents";
import applyForJob from "@salesforce/apex/ApplicationService.applyForJob";
import getJobMatches from "@salesforce/apex/SkillMatchingService.getJobMatches";

export default class SkillBridgePlacements extends LightningElement {
  students = [];
  matches = [];
  selectedStudentId;
  studentsError;
  matchesError;
  loading = false;
  @wire(getStudents) wiredStudents({ data, error }) {
    if (data) {
      this.students = data;
      this.studentsError = undefined;
    } else if (error)
      this.studentsError =
        error.body?.message || "Student records could not be loaded.";
  }
  @wire(getJobMatches, { studentId: "$selectedStudentId" }) wiredMatches({
    data,
    error
  }) {
    if (data) {
      this.matches = data.map((item) => ({
        ...item,
        applyDisabled: !item.eligible
      }));
      this.matchesError = undefined;
    } else if (error) {
      this.matches = [];
      this.matchesError =
        error.body?.message || "Job matches could not be loaded.";
    }
  }
  get studentOptions() {
    return this.students.map((student) => ({
      label:
        student.Name +
        " ? " +
        student.Roll_Number__c +
        " ? CGPA " +
        (student.CGPA__c ?? "N/A"),
      value: student.Id
    }));
  }
  get hasStudent() {
    return Boolean(this.selectedStudentId);
  }
  handleStudentChange(event) {
    this.selectedStudentId = event.detail.value;
  }
  async handleApply(event) {
    this.loading = true;
    try {
      await applyForJob({
        studentId: this.selectedStudentId,
        jobId: event.currentTarget.dataset.jobId
      });
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Application submitted",
          message: "The application was saved successfully.",
          variant: "success"
        })
      );
    } catch (error) {
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Could not apply",
          message: error.body?.message || "Please try again.",
          variant: "error"
        })
      );
    } finally {
      this.loading = false;
    }
  }
}
