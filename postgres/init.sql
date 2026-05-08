CREATE DATABASE hive_metastore;
CREATE SCHEMA IF NOT EXISTS medallion;

CREATE TABLE IF NOT EXISTS medallion.pipeline_runs (
    id SERIAL PRIMARY KEY,
    run_id VARCHAR(100) UNIQUE NOT NULL,
    pipeline_name VARCHAR(100) NOT NULL,
    layer VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL,
    started_at TIMESTAMP NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMP,
    metadata_json JSONB,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medallion.metadata_quality (
    id SERIAL PRIMARY KEY,
    run_id VARCHAR(100) NOT NULL,
    dimension VARCHAR(50) NOT NULL,
    score DECIMAL(5,2) NOT NULL,
    status VARCHAR(10) NOT NULL,
    evaluated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    details JSONB,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medallion.lineage_records (
    id SERIAL PRIMARY KEY,
    run_id VARCHAR(100) NOT NULL,
    source_entity VARCHAR(200) NOT NULL,
    target_entity VARCHAR(200) NOT NULL,
    process_name VARCHAR(200) NOT NULL,
    lineage_json JSONB,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medallion.glossary_terms (
    id SERIAL PRIMARY KEY,
    term VARCHAR(200) UNIQUE NOT NULL,
    definition TEXT,
    domain VARCHAR(100),
    atlas_guid VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medallion.classification_types (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_pipeline_layer ON medallion.pipeline_runs(layer);
CREATE INDEX idx_pipeline_status ON medallion.pipeline_runs(status);
CREATE INDEX idx_quality_dimension ON medallion.metadata_quality(dimension);
CREATE INDEX idx_lineage_source ON medallion.lineage_records(source_entity);
CREATE INDEX idx_lineage_target ON medallion.lineage_records(target_entity);
CREATE INDEX idx_glossary_term ON medallion.glossary_terms(term);
