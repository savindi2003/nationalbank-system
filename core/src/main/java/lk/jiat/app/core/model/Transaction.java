package lk.jiat.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "transactions")
@NamedQueries({
        @NamedQuery(
                name = "Transaction.countTodayTransactions",
                query = "SELECT COUNT(t) FROM Transaction t WHERE function('date', t.transactionDate) = CURRENT_DATE"
        ),
        @NamedQuery(
                name = "Transaction.totalDepositsToday",
                query = "SELECT SUM(t.amount) FROM Transaction t WHERE t.transactionType = :transactionType AND function('date', t.transactionDate) = CURRENT_DATE"
        ),
        @NamedQuery(
                name = "Transaction.totalWithdrawalsToday",
                query = "SELECT SUM(t.amount) FROM Transaction t WHERE t.transactionType = :transactionType AND function('date', t.transactionDate) = CURRENT_DATE"
        ),
        @NamedQuery(
                name = "Transaction.findByAccountNumber",
                query = "SELECT t FROM Transaction t WHERE t.account.accountNumber = :accountNo"
        )
})
public class Transaction implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long transactionId;

    @ManyToOne
    @JoinColumn(name = "account_id", nullable = false)
    private Account account;

    @Enumerated(EnumType.STRING)
    private Status status = Status.INACTIVE;

    @Enumerated(EnumType.STRING)
    private TransactionType transactionType;

    private BigDecimal amount;

    private LocalDateTime transactionDate;

    private String description;
    private String referenceNumber;
    private BigDecimal balanceAfterTransaction;
    private LocalDateTime createdAt;

    public Transaction() {
    }

    public Transaction(String txId, String sourceAcc, String targetAcc, BigDecimal amount, LocalDateTime now) {
    }

    public Long getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(Long transactionId) {
        this.transactionId = transactionId;
    }

    public Account getAccount() {
        return account;
    }

    public void setAccount(Account account) {
        this.account = account;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status status) {
        this.status = status;
    }

    public TransactionType getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(TransactionType transactionType) {
        this.transactionType = transactionType;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public LocalDateTime getTransactionDate() {
        return transactionDate;
    }

    public void setTransactionDate(LocalDateTime transactionDate) {
        this.transactionDate = transactionDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getReferenceNumber() {
        return referenceNumber;
    }

    public void setReferenceNumber(String referenceNumber) {
        this.referenceNumber = referenceNumber;
    }

    public BigDecimal getBalanceAfterTransaction() {
        return balanceAfterTransaction;
    }

    public void setBalanceAfterTransaction(BigDecimal balanceAfterTransaction) {
        this.balanceAfterTransaction = balanceAfterTransaction;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
