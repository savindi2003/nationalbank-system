package lk.jiat.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "accounts")
@NamedQueries({
        @NamedQuery(
                name = "Account.findByAccountNumber",
                query = "SELECT a FROM Account a WHERE a.accountNumber = :accountNumber"
        ),
        @NamedQuery(
                name = "Account.countByOwner",
                query = "SELECT COUNT(a) FROM Account a WHERE a.owner.id = :ownerId"
        ),
        @NamedQuery(
                name = "Account.findAll",
                query = "SELECT a FROM Account a JOIN FETCH a.owner"
        ),
        @NamedQuery(
                name = "Account.findByAccountNumber",
                query = "SELECT a FROM Account a WHERE a.accountNumber = :accountNumber"
        ),
        @NamedQuery(
                name = "Account.searchByOwnerNameOrAccountNumber",
                query = "SELECT a FROM Account a WHERE LOWER(a.accountNumber) LIKE LOWER(CONCAT('%', :keyword, '%')) OR LOWER(a.owner.name) LIKE LOWER(CONCAT('%', :keyword, '%'))")

})

public class Account implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 20, unique = true, nullable = false)
    private String accountNumber;

    @ManyToOne(cascade = CascadeType.ALL)
    @JoinColumn(name = "owner_id", nullable = false)
    private AccountOwner owner;

    @Enumerated(EnumType.STRING)
    private Status status = Status.ACTIVE;

    @Enumerated(EnumType.STRING)
    private AccountType accountType;

    @Column(precision = 18, scale = 2)
    private BigDecimal balance;

    @Column(name = "opened_date")
    private LocalDate openedDate;

    private String name;

    public Account() {
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getAccountNumber() {
        return accountNumber;
    }

    public void setAccountNumber(String accountNumber) {
        this.accountNumber = accountNumber;
    }

    public AccountOwner getOwner() {
        return owner;
    }

    public void setOwner(AccountOwner owner) {
        this.owner = owner;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status status) {
        this.status = status;
    }

    public AccountType getAccountType() {
        return accountType;
    }

    public void setAccountType(AccountType accountType) {
        this.accountType = accountType;
    }

    public BigDecimal getBalance() {
        return balance;
    }

    public void setBalance(BigDecimal balance) {
        this.balance = balance;
    }

    public LocalDate getOpenedDate() {
        return openedDate;
    }

    public void setOpenedDate(LocalDate openedDate) {
        this.openedDate = openedDate;
    }
}
