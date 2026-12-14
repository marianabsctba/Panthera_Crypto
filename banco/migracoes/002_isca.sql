-- Carteira isca: seed plantada de propósito onde um invasor procuraria. Qualquer gasto dela é invasão.
ALTER TABLE carteiras
  ADD COLUMN isca boolean NOT NULL DEFAULT false,
  ADD COLUMN isca_local text CHECK (length(isca_local) <= 200),
  ADD CONSTRAINT isca_local_so_em_isca CHECK (isca OR isca_local IS NULL);
