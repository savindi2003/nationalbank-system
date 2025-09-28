package lk.jiat.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.time.LocalDate;


@NamedQueries({
        @NamedQuery(
                name = "InterestRate.findCurrentByAccountType",
                query = "SELECT i FROM InterestRate i " +
                        "WHERE i.accountType = :type " +
                        "AND i.effectiveFrom <= :today " +
                        "AND (i.effectiveTo IS NULL OR i.effectiveTo > :today) " +
                        "ORDER BY i.effectiveFrom DESC"
        )
})

@Entity
@Table(name = "interestRate")
@Cacheable(value = true)
public class InterestRate implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    private AccountType accountType;    //Savings or fix deposit

    private double rate; // e.g. 0.12 for 12%

    private LocalDate effectiveFrom;
    private LocalDate effectiveTo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public AccountType getAccountType() {
        return accountType;
    }

    public void setAccountType(AccountType accountType) {
        this.accountType = accountType;
    }

    public double getRate() {
        return rate;
    }

    public void setRate(double rate) {
        this.rate = rate;
    }

    public LocalDate getEffectiveFrom() {
        return effectiveFrom;
    }

    public void setEffectiveFrom(LocalDate effectiveFrom) {
        this.effectiveFrom = effectiveFrom;
    }

    public LocalDate getEffectiveTo() {
        return effectiveTo;
    }

    public void setEffectiveTo(LocalDate effectiveTo) {
        this.effectiveTo = effectiveTo;
    }
}
