package com.voting.model;

public class Candidate {
    private int candidateId;
    private String candidateName;
    private String partyName;
    private String symbol;
    private int votesCount;

    public Candidate() {}

    public Candidate(int candidateId, String candidateName, String partyName, String symbol, int votesCount) {
        this.candidateId = candidateId;
        this.candidateName = candidateName;
        this.partyName = partyName;
        this.symbol = symbol;
        this.votesCount = votesCount;
    }

    public int getCandidateId() { return candidateId; }
    public void setCandidateId(int candidateId) { this.candidateId = candidateId; }

    public String getCandidateName() { return candidateName; }
    public void setCandidateName(String candidateName) { this.candidateName = candidateName; }

    public String getPartyName() { return partyName; }
    public void setPartyName(String partyName) { this.partyName = partyName; }

    public String getSymbol() { return symbol; }
    public void setSymbol(String symbol) { this.symbol = symbol; }

    public int getVotesCount() { return votesCount; }
    public void setVotesCount(int votesCount) { this.votesCount = votesCount; }
}
