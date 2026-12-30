# The signature scan: contracts that check a signature and make an owner-type call in the same transaction

Four runs on 2026-12-30 (04:59, 05:01, 05:18, 05:20 UTC) cover blocks 14,000,000 to 26,745,000 with no gap. Below 14,000,000 was not scanned.

| Run | Windows that returned |
|---|---|
| 1 | 22.0M to 25.6M, in 100,000s |
| 2 | 25.6M to 26.745M in 100,000s; 17.0M to 17.8M, 18.2M to 18.4M, 18.8M to 19.4M in 200,000s |
| 3 | 17.8M to 18.2M, 18.4M to 18.8M, 19.4M to 21.0M, in 80,000s |
| 4 | 21.0M to 22.0M in 80,000s; 14.0M to 17.0M in 150,000s |

Query, for blocks A to B (table `default.canonical_execution_traces`; W is the common FROM and WHERE):

```sql
WITH ad AS (SELECT DISTINCT transaction_hash h, action_from x W AND substring(action_input,1,10) IN (AD)
              AND action_call_type='call' AND trace_address!='' AND action_from!=action_to),
     sf AS (SELECT DISTINCT transaction_hash h, action_to x W AND substring(action_input,1,10) IN (SF)
              AND transaction_hash GLOBAL IN (SELECT h FROM ad))
SELECT action_from, uniqExact(transaction_hash), max(block_number), any(transaction_hash) W
  AND (action_to='0x0000000000000000000000000000000000000001' OR substring(action_input,1,10)='0x1626ba7e')
  AND (transaction_hash,action_from) GLOBAL IN (SELECT h,x FROM ad)
  AND (transaction_hash,action_from) GLOBAL NOT IN (SELECT h,x FROM sf)
GROUP BY action_from
-- W: FROM default.canonical_execution_traces WHERE meta_network_name='mainnet'
--    AND block_number>=A AND block_number<B AND action_type='call'
```

- AD: `0xf2fde38b 0x3659cfe6 0x4f1ef286 0x99a88ec4 0x9623609d 0x2f2ff15d 0xd547741f 0x13af4035 0x468721a7 0x5229073f 0x01d5062a 0x8f2a0bb0 0x3a66f901 0x0825f38f 0x134008d3 0xe38335e5 0x8456cb59 0x3f4ba83a 0x65fae35e 0x8f283970 0x79ba5097 0x4dd18bf5 0x7a9e5e4b 0xfca3b5aa 0x983b2d56 0xab033ea9 0xd784d426 0x1cff79cd`
- SF, the calls that mark a plain Safe, account or old multisig, which are left out: `0x6a761202 0xc6427474 0xc01a8c84 0x51945447 0xb61d27f6 0x18dfb3c7`

What it can miss: an owner-type call not on AD; a contract that checks the signature in one transaction and acts in another; a check made by another contract than the one that acts; a contract that has not acted since block 14,000,000.
