-- XATU clickhouse-raw, mainnet (default database, meta_network_name = 'mainnet'). State and logs up to block 26,650,000.
-- "Delegated at the block": the latest canonical_execution_code_diffs.to_value (by block, tx index, internal index)
-- from block 22,431,084 (Prague) to 26,650,000 starts with 0xef0100. <...> marks a list taken from cards.tsv.

-- Q1. PQ-20: accounts per delegate, with their ETH (balance_diffs), for the delegates whose first 8 hex are <P8>;
-- then the accounts of the 12 delegates that have any (pq20_accounts_raw.txt).
WITH d AS (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur
   FROM default.canonical_execution_code_diffs WHERE meta_network_name='mainnet' AND block_number BETWEEN 22431084 AND 26650000
   AND (startsWith(to_value,'0xef0100') OR startsWith(from_value,'0xef0100')) GROUP BY address
   HAVING startsWith(cur,'0xef0100') AND substring(cur,9,8) IN (<P8>)),
 b AS (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) bal FROM default.canonical_execution_balance_diffs
   WHERE meta_network_name='mainnet' AND block_number<=26650000 AND address GLOBAL IN (SELECT address FROM d) GROUP BY address)
SELECT substring(d.cur,9) delegate, count() accounts, countIf(b.bal>0) with_eth, round(sum(toFloat64(b.bal))/1e18,4) eth
FROM d LEFT JOIN b ON b.address=d.address GROUP BY delegate ORDER BY accounts DESC;

SELECT substring(cur,9,8) d, address FROM (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur
   FROM default.canonical_execution_code_diffs WHERE meta_network_name='mainnet' AND block_number BETWEEN 22431084 AND 26650000
   AND (to_value IN (<'0xef0100'||delegate>) OR from_value IN (<'0xef0100'||delegate>)) GROUP BY address)
WHERE cur IN (<'0xef0100'||delegate>) ORDER BY d;

-- Q2. PQ-23: EntryPoint deposits. Accounts from Deposited (topic0 0x2da466a7...) topic1; the deposit is the low
-- 112 bits of slot keccak256(account . 0) of the EntryPoint (StakeManager.deposits), read from storage_diffs.
WITH dep AS (SELECT DISTINCT address ep, concat('0x',substring(topic1,27)) acc,
     lower(concat('0x', hex(keccak256(concat(unhex(substring(topic1,3)), unhex(repeat('0',64))))))) slot
   FROM default.canonical_execution_logs WHERE meta_network_name='mainnet' AND block_number <= 26650000 AND address IN (<EPS>)
   AND topic0='0x2da466a7b24304f47e87fa2e1e5a81b9831ce54fec19055ce277ca2f39ba42c4'),
 st AS (SELECT address ep, slot, argMax(to_value,(block_number,transaction_index,internal_index)) v FROM default.canonical_execution_storage_diffs
   WHERE meta_network_name='mainnet' AND block_number<=26650000 AND address IN (<EPS>) AND slot GLOBAL IN (SELECT slot FROM dep) GROUP BY ep, slot),
 cd AS (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur FROM default.canonical_execution_code_diffs
   WHERE meta_network_name='mainnet' AND block_number BETWEEN 22431084 AND 26650000 AND address GLOBAL IN (SELECT acc FROM dep) GROUP BY address),
 j AS (SELECT dep.ep ep, dep.acc acc, bitAnd(reinterpretAsUInt256(reverse(unhex(substring(st.v,3)))), toUInt256('5192296858534827628530496329220095')) dd, cd.cur cur
   FROM dep LEFT JOIN st ON dep.ep=st.ep AND dep.slot=st.slot LEFT JOIN cd ON cd.address = dep.acc)
SELECT ep, count() depositors, countIf(dd>0) with_deposit, sum(toFloat64(dd))/1e18 eth,
  countIf(dd>0 AND startsWith(cur,'0xef0100')) with_deposit_delegated, countIf(dd >= toUInt256('10000000000000000')) ge_0_01
FROM j GROUP BY ep;
-- and the 25 largest per EntryPoint: ... SELECT ep, acc, toString(dd) FROM j WHERE dd > 0 ORDER BY ep, dd DESC LIMIT 25 BY ep

-- Q3. PQ-26: transaction senders per contract, and those delegated at the block.
WITH s AS (SELECT DISTINCT to_address c, from_address a FROM default.canonical_execution_transaction
   WHERE meta_network_name='mainnet' AND block_number<=26650000 AND to_address IN (<PQ26>)),
 d AS (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur FROM default.canonical_execution_code_diffs
   WHERE meta_network_name='mainnet' AND block_number BETWEEN 22431084 AND 26650000 AND address GLOBAL IN (SELECT a FROM s)
   GROUP BY address HAVING startsWith(cur,'0xef0100'))
SELECT c, uniqExact(a) senders, uniqExactIf(a, a GLOBAL IN (SELECT address FROM d)) delegated FROM s GROUP BY c;
-- the CryptoCyte tokens' Transfer (0xddf252ad...) recipients: DISTINCT substring(topic2,27) of their logs.

-- Q4. PQ-15, PQ-22, PQ-35: addresses named in indexed topics 1-3 of each contract's logs, and those delegated.
WITH t AS (SELECT address c, arrayJoin([topic1,topic2,topic3]) tp FROM default.canonical_execution_logs
   WHERE meta_network_name='mainnet' AND block_number<=26650000 AND address IN (<PQ15, PQ22, PQ35>)),
 n AS (SELECT DISTINCT c, concat('0x',substring(tp,27)) a FROM t WHERE startsWith(tp,'0x000000000000000000000000')
   AND tp != '0x0000000000000000000000000000000000000000000000000000000000000000' AND substring(tp,27,8) != '00000000'),
 d AS (SELECT address, argMax(to_value,(block_number,transaction_index,internal_index)) cur FROM default.canonical_execution_code_diffs
   WHERE meta_network_name='mainnet' AND block_number BETWEEN 22431084 AND 26650000 AND address GLOBAL IN (SELECT a FROM n)
   GROUP BY address HAVING startsWith(cur,'0xef0100'))
SELECT c, count() named, countIf(a GLOBAL IN (SELECT address FROM d)) delegated FROM n GROUP BY c ORDER BY named DESC;
-- listed: every named address of a card with at most 30, and the delegated ones of the others (except the four
-- largest: 0x31efc4ae, 0x5e4861a8, 0xd216153c, 0x35d173cd, counted only).
