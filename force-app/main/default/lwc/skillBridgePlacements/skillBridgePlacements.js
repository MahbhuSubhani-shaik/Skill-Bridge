import { LightningElement, wire } from "lwc";
import { refreshApex } from "@salesforce/apex";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import getStudents from "@salesforce/apex/ApplicationService.getStudents";
import applyForJob from "@salesforce/apex/ApplicationService.applyForJob";
import getJobMatches from "@salesforce/apex/SkillMatchingService.getJobMatches";

export default class SkillBridgePlacements extends LightningElement {
  students = [];
  matches = [];
  selectedStudentId;
  selectedJobType = "All";
  studentsError;
  matchesError;
  loading = false;
  loadingStudents = true;
  loadingMatches = false;
  wiredMatchesResult;

  @wire(getStudents) wiredStudents({ data, error }) {
    if (data) {
      this.students = data;
      this.studentsError = undefined;
      this.loadingStudents = false;
    } else if (error) {
      this.studentsError =
        error.body?.message || "Student records could not be loaded.";
      this.loadingStudents = false;
    }
  }

  @wire(getJobMatches, { studentId: "$selectedStudentId" }) wiredMatches(
    result
  ) {
    this.wiredMatchesResult = result;
    const { data, error } = result;
    if (data) {
      this.matches = data.map((item) => ({
        ...item,
        applyLabel: item.hasApplied
          ? "Already Applied"
          : item.cgpaEligible
            ? "Apply Now"
            : "Not Eligible",
        applyDisabled: !item.eligible
      }));
      this.matchesError = undefined;
      this.loadingMatches = false;
    } else if (error) {
      this.matches = [];
      this.matchesError =
        error.body?.message || "Job matches could not be loaded.";
      this.loadingMatches = false;
    }
  }

  get studentOptions() {
    return this.students.map((student) => ({
      label: `${student.Name} • ${student.Roll_Number__c} • CGPA ${student.CGPA__c ?? "N/A"}`,
      value: student.Id
    }));
  }

  get jobTypeOptions() {
    const jobTypes = [...new Set(this.matches.map((match) => match.jobType))]
      .filter(Boolean)
      .sort();
    return [
      { label: "All job types", value: "All" },
      ...jobTypes.map((jobType) => ({ label: jobType, value: jobType }))
    ];
  }

  get visibleMatches() {
    if (this.selectedJobType === "All") {
      return this.matches;
    }
    return this.matches.filter(
      (match) => match.jobType === this.selectedJobType
    );
  }

  get hasStudent() {
    return Boolean(this.selectedStudentId);
  }

  get hasVisibleMatches() {
    return this.visibleMatches.length > 0;
  }

  get showNoMatches() {
    return (
      this.hasStudent &&
      !this.loadingMatches &&
      !this.matchesError &&
      !this.hasVisibleMatches
    );
  }

  get showSpinner() {
    return this.loading || this.loadingStudents || this.loadingMatches;
  }

  handleStudentChange(event) {
    this.selectedStudentId = event.detail.value;
    this.selectedJobType = "All";
    this.loadingMatches = true;
    this.matchesError = undefined;
  }

  handleJobTypeChange(event) {
    this.selectedJobType = event.detail.value;
  }

  async handleApply(event) {
    this.loading = true;
    try {
      await applyForJob({
        studentId: this.selectedStudentId,
        jobId: event.currentTarget.dataset.jobId
      });
      this.loadingMatches = true;
      await refreshApex(this.wiredMatchesResult);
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
