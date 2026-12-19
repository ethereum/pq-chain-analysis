---
id: contract-0da54dd5-rotate-signer-before-migrating
format: 2
title: USDT payout fails if its bank signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the bank signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  name: "BankAuthorizedUSDTDistributor"
  code: verified
  code_url: https://etherscan.io/address/0x0da54dd56ebebb0de962d6c356cecdbec5960783#code
  copies: 14
  family: 5dfe7d719dd9bcacc060f861c7a6fdcd
  admin: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bank signer with setBankWallet before the account 0xc946…5e1f moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: 6006549091506001600160a01b0380831664010000000090920416146105bb5760405162461bcd60e51b815260206004820152601060248201526f696e76616c69642062616e6b20736967
  says: the recovered address is compared with the signer kept in slot 6 and the call reverts "invalid bank sig"
    if they differ
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  fn: bankWallet()(address)
  is: '0xc94695817bC7b36d150a1288C6eB35360d015e1F'
  says: the bank signer kept in storage is 0xc946…5e1f
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
  - what
- id: owner
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  fn: owner()(address)
  is: '0xab80712ebf19C2F906866c0B984Df4c3b6e74284'
  says: the owner is 0xab80…4284
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the owner''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  min: 1
  says: the owner has sent transactions
  for:
  - what
- id: setter-owner
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  data: '0x5f318ec50000000000000000000000000000000000000000000000000000000000000001'
  from: '0xab80712ebf19c2f906866c0b984df4c3b6e74284'
  is: 0x
  says: setBankWallet succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  data: '0x5f318ec50000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: setBankWallet reverts OwnableUnauthorizedAccount for any other caller
  for:
  - evidence-2
  - justification
- id: permit-other
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  data: '0x332e80d2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: startDistributionWithPermit reverts OwnableUnauthorizedAccount for a caller other than the owner
  for:
  - what
- id: recipients
  storage: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: four recipients are set (the length of the array the payout requires to be non-empty)
  for:
  - what
- id: total
  call: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  fn: totalToDistribute()(uint256)
  is: '1000000000000000'
  says: 1,000,000,000 USDT (6 decimals) is set to pay
  for:
  - what
- id: balance-check
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: 696e73756666696369656e742062616c616e6365
  says: the payout reverts "insufficient balance" when the USDT held is below the total
  for:
  - what
- id: token
  bytecode: '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  has: dac17f958d2ee523a2206206994597c13d831ec7
  says: the payout token, USDT, is embedded in the runtime code
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0da54dd56ebebb0de962d6c356cecdbec5960783'
  is: '0'
  says: the contract holds no USDT at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0da54dd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDT payout contract, judged from bytecode (candidate): the owner-only payout also
    needs an ECDSA signature recovered to the stored bank signer (an account without code), no ERC-1271; the owner
    (live, nonce 323) replaces it with setBankWallet. The payout cannot run at the block (0 USDT held against the
    amount set), and the owner can fund it again. A migration notice: INFORMATIONAL PQ-17 (was LOW), impact liveness.
    The 13 other copies are not covered. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle each claim: ecrecover vs stored bankWallet 0xc946\u20265e1f (no code, no 1271), owner-only setBankWallet from live 7702 owner, 4 recipients, 1e9 USDT total, 0 held"
  claims: "553b9026c3c7e341a02f866ccc59e633317fc5c55de1517a32ce4f54c48228d2"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer's ECDSA recovery, the owner-only setter exercised both ways and the signer being a code-less account are checked at the block"
  claims: "af91ad1f8bcf3c3710d582a14b6b1b4be0374dd27ee871a1afd8a7fc03fe83f6"
related: []
---

## What happens

The owner's USDT payout needs an ECDSA signature of the bank signer kept in storage. It cannot run now: it holds no USDT against 1,000,000,000 set to pay; the owner can fund it. If the signer's account takes real code, the payout fails; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0x0da54dd56ebebb0de962d6c356cecdbec5960783#code) recovers the signature with ecrecover and reverts "invalid bank sig" unless it is the stored bank signer.
- [setBankWallet](https://etherscan.io/address/0x0da54dd56ebebb0de962d6c356cecdbec5960783#code) replaces the signer; only the owner 0xab80…4284, an account with an EIP-7702 delegation, can call it.
- The signer at the block is [0xc946…5e1f](https://etherscan.io/address/0xc94695817bc7b36d150a1288c6eb35360d015e1f), an account without code.

## Reviewer notes

### Mechanism

The code was read from the bytecode. startDistributionWithPermit (0x332e80d2) first requires the caller to be the owner (slot 0, OwnableUnauthorizedAccount), then a master wallet (slot 3), a total above zero (slot 4), at least one recipient (slot 5) and an unexpired deadline. It hashes an EIP-712 digest, refuses a digest already used (mapping at slot 7), recovers the signer with the ecrecover precompile (all remaining gas) and reverts "invalid bank sig" unless it equals the address kept in slot 6 above its low 32 bits (bankWallet()). It then requires the contract's USDT balance to cover the total ("insufficient balance") and pays the recipients. setBankWallet (0x5f318ec5) is owner-only, rejects the zero address and rewrites that field of slot 6. At the block the owner is 0xab80…4284 (EIP-7702 delegation, nonce 323), the signer 0xc946…5e1f has no code, 4 recipients are set, the total is 1,000,000,000 USDT (6 decimals) and the USDT balance is 0, so the payout reverts on its balance check until someone funds the contract. A separate owner-only function (0x8b9b1cbd) sends the whole USDT balance to the master wallet without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a closed path: the payout is dormant (no USDT held), but the owner is a live account that can fund it with a plain USDT transfer.
- Ruled out: a fixed signer: setBankWallet succeeds from the owner at the block and reverts for any other caller.
- Ruled out: a gas fault: the recovery passes all remaining gas to the precompile, so the new price breaks nothing by itself.
- Ruled out: other copies: 13 more addresses run this code with their own state; this card speaks of this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
