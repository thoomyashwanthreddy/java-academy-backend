-- Additive, no changes to existing accounts, curriculum, or learner progress.
CREATE TABLE runner_provider_usage (
    provider varchar(32) NOT NULL,
    credit_day date NOT NULL,
    used integer NOT NULL CHECK (used > 0),
    PRIMARY KEY (provider, credit_day)
);
