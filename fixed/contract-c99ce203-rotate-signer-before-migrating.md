---
id: contract-c99ce203-rotate-signer-before-migrating
format: 2
title: Claims stop unless the oracle key rotates before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signing account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  code: bytecode
  code_url: https://etherscan.io/address/0xc99ce2035fd56c8160cdd61268de1ee66acdb916#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe47c3e290303feff8893b6cc49538c6757286450'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Store a fresh oracle key with setOracle before the current oracle account takes real code.
evidence_level: bytecode
checks:
- id: oracle
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: oracle()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the key each claim's signature must recover, as stored
  for:
  - what
- id: owner
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: owner()(address)
  is: '0xe47c3e290303feff8893b6cc49538c6757286450'
  says: the account setOracle requires, the same account as the oracle
  for:
  - what
- id: keycode
  code: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: empty
  says: the trusted key is a plain account, not a contract
  for:
  - notes
- id: keynonce
  nonce: '0xe47c3e290303feff8893b6cc49538c6757286450'
  is: '387'
  says: the key's account is a live sender
  for:
  - notes
- id: cmp1
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 5b6003546001600160a01b03166001600160a01b031661109a916001600160a01b031614610e0b56
  says: the first claim function continues only when the recovered signer equals the stored key
  for:
  - evidence-2
  - justification
  - what
- id: cmp2
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 6003546001600160a01b03166001600160a01b0316611531916001600160a01b031614610e0b56
  says: the second claim function compares the signer with the same stored key slot
  for:
  - evidence-2
  - what
- id: allgas
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 60015afa
  says: the recovery forwards all gas to the precompile, not a fixed amount
  for:
  - evidence-2
- id: badsig
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 6d426164206f7261636c6520736967
  says: the revert on the failed comparison carries the text Bad oracle sig
  for:
  - what
- id: eip191
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: both claim functions hash their request behind the Ethereum signed message prefix
  for:
  - notes
- id: setoracle
  bytecode: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  has: 60025460081c6001600160a01b0316330361078857600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: setOracle requires the caller to be the owner held in slot 2 and writes the new key into slot 3
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notowner
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: setOracle(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Not owner
  says: a caller other than the owner is refused
  for:
  - action
  - evidence-3
  - what
- id: claimtx
  tx: '0x8c3c610ba627cf3d2da6e5d7ab730f7798579bb7e43a92a5b4909019a2e7d1d0'
  to: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  ok: true
  says: the oracle's signed claim succeeded on chain
  for:
  - evidence-1
  - what
- id: mintlogs
  logs: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26148622
  to: 26148622
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000002faf080'
  says: that block's one Transfer moved the claim's 50 tokens from the zero address
  for:
  - evidence-1
  - what
- id: claimdone
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  data: '0x030f06d59f47854fd8cff52130f945dc762c96130555b893feb0019028ca8cf054a1d654000000000000000000000000e47c3e290303feff8893b6cc49538c67572864500000000000000000000000000000000000000000000000000000000002faf080000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65c000000000000000000000000e47c3e290303feff8893b6cc49538c675728645000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ce4affe80ceac45977df087278f49d5bc70a0c8841e5ebe49d751fb9ac78c99d688a32c8aedc43b827d6e2df989c281e6297223c22db9b3e200627c38084c12f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Already processed
  says: the real claim's request id is already spent
  for:
  - evidence-1
- id: claimkey
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  data: '0x030f06d59f47854fd8cff52130f945dc762c96130555b893feb0019028ca8cf054a1d654000000000000000000000000e47c3e290303feff8893b6cc49538c67572864500000000000000000000000000000000000000000000000000000000002faf080000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65c000000000000000000000000e47c3e290303feff8893b6cc49538c675728645000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ce4affe80ceac45977df087278f49d5bc70a0c8841e5ebe49d751fb9ac78c99d688a32c8aedc43b827d6e2df989c281e6297223c22db9b3e200627c38084c12f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xc99ce2035fd56c8160cdd61268de1ee66acdb916':
      stateDiff:
        '0x8a715c6f363d69c1df79167f06ceef47e519cf6a518174ee095c1669ad037c76': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Bad oracle sig
  says: with the id cleared, a different stored key refuses the same signature
  for:
  - what
- id: wrongid
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  data: '0x030f06d53f47854fd8cff52130f945dc762c96130555b893feb0019028ca8cf054a1d654000000000000000000000000e47c3e290303feff8893b6cc49538c67572864500000000000000000000000000000000000000000000000000000000002faf080000000000000000000000000000000000000000000000000000000000000dead66a80b61b29ec044d14c4c8c613e762ba1fb8eeb0c454d1ee00ed6dedaa5b5c500000000000000000000000000000000000000000000000000000000018ef65c000000000000000000000000e47c3e290303feff8893b6cc49538c675728645000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ce4affe80ceac45977df087278f49d5bc70a0c8841e5ebe49d751fb9ac78c99d688a32c8aedc43b827d6e2df989c281e6297223c22db9b3e200627c38084c12f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe47c3e290303feff8893b6cc49538c6757286450'
  reverts_with: Bad oracle sig
  says: 'the signature is checked, not the caller: the oracle''s own account with a changed id is refused'
  for:
  - evidence-2
  - what
- id: flagslot
  storage: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  slot: '0x8a715c6f363d69c1df79167f06ceef47e519cf6a518174ee095c1669ad037c76'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the real claim's id is marked processed in the mapping the check reads
  for:
  - notes
- id: tokbal
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  is: '0'
  says: the contract holds no ether
  for:
  - notes
- id: supply
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: totalSupply()(uint256)
  is: '101050000000'
  says: the token's supply at the block
  for:
  - notes
- id: minted
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: totalMinted()(uint256)
  is: '101050000000'
  says: the minted counter equals the supply
  for:
  - notes
- id: tokname
  call: '0xc99ce2035fd56c8160cdd61268de1ee66acdb916'
  fn: name()(string)
  is: Tether USD
  says: the token's name on chain
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c99ce203, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token named ''Tether USD'' that is not the canonical one (bytecode evidence, card stays a candidate;
    /bin/bash held): issuance runs only through two claim functions whose request must carry an ECDSA signature
    recovering to the oracle key stored in slot 3 — the code''s two claim bodies each recover via one all-gas staticcall
    to the precompile, compare against slot 3 through the shared ''Bad oracle sig'' helper, mark the request id,
    and mint (no signature-less mint path; the dispatcher holds exactly 22 selectors). The oracle key is replaceable
    only by the owner''s setOracle, and owner and oracle are the same live codeless EOA (nonce 387). Re-rated LOW
    to INFORMATIONAL: PQ-17 migration notice — both claims revert ''Bad oracle sig'' once that account takes real
    code, until the holder rotates the key; an EIP-7702 delegation keeps working. The signed message could not be
    replayed byte-identically (some input resisted reconstruction) — acceptance rests on the bytecode comparison,
    the succeeded claim transaction (block 26,148,622, one Transfer from zero, 50 tokens), and the spent-id/changed-id
    refusals, which the refuter''s disassembly corroborates selector by selector. Unlike the sibling card 457dc6c0
    there is no owner-only issue() path. Existing balances transfer without signatures; only new issuance waits
    on the key. Author and refuter agree (15 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-runs and my disassembly confirm both claims require the stored slot-3 key's signature, setOracle is owner-gated (owner=oracle today, succeeds from it), and no cap, pause or ERC-1271 path exists."
  claims: "864be85517f1ae817dd013ba4ad91b97925b2f8f583e86e7129602d0fc6a93dc"
related: []
---

## What happens

New tokens are issued through two functions that accept a request only when the stored oracle key signed it. If that account takes real code, EIP-8151 recovers nothing and both claims revert; a 7702 delegation still works. The owner, the same account today, can store a new key with setOracle.

## Evidence

- The oracle's [claim](https://etherscan.io/tx/0x8c3c610ba627cf3d2da6e5d7ab730f7798579bb7e43a92a5b4909019a2e7d1d0) minted 50 tokens from the zero address; sending it again reverts Already processed.
- [The code](https://etherscan.io/address/0xc99ce2035fd56c8160cdd61268de1ee66acdb916#code) recovers the claim's signer and continues only when it equals the stored key; a changed id reverts.
- setOracle [in the code](https://etherscan.io/address/0xc99ce2035fd56c8160cdd61268de1ee66acdb916#code) writes that key and refuses every caller but the owner.

## Reviewer notes

### Mechanism

Unverified bytecode, one address. Two external functions (selectors 0x030f06d5 and 0x89ae735c, the second taking six bytes arguments) are the issuance path: each hashes its request fields behind the '\x19Ethereum Signed Message:\n32' prefix, recovers the signer with a staticcall to the precompile at 0x01 forwarded all gas (60015afa), and requires the result to equal the address in storage slot 3 (oracle()), reverting 'Bad oracle sig' otherwise. Earlier gates: the request's id must be unprocessed (a mapping keyed keccak(id, 9) - the real claim's id reads 1 there), the lock target must equal the constant 0xdEaD (LOCK_ADDRESS(), 'Invalid lock target'), and the amount and the filler address must be nonzero ('Zero amount', 'Zero recipient'). On a match the id is marked processed, a record is appended to the locks array (slot 10, six slots per entry), the amount is added to totalLocked (slot 5) and totalMinted, and the tokens are minted with a Transfer from the zero address plus a Minted event. setOracle(address) requires the caller to equal the owner packed in the upper bits of slot 2 (owner()) and writes the new key into slot 3, reverting 'Not owner'. No pause flag is read on the claim path; transfers and approvals are standard ERC-20 and never touch a signature. The function table holds 22 selectors and nothing besides the two claims writes totalSupply or mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the single recovery site forwards all gas to the precompile (60015afa), so the higher recovery price cannot exhaust it.
- Ruled out: An ERC-1271 path for a signer with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code.
- Ruled out: The caller being trusted instead of the key: the same request with its id changed reverts Bad oracle sig even from the oracle's own account.
- Ruled out: The key being unset or a contract: slot 3 holds 0xe47c3e290303feff8893b6cc49538c6757286450, an account with no code and nonce 387 that sent the claim transactions.
- Ruled out: Another issuance path: the function table holds 22 selectors - the ERC-20 set, view getters, setOracle and the two claims; the only stores outside the claims are allowance and balance moves.
- Ruled out: A second address running this code: the study's family for this code hash holds this address alone.
- Ruled out: A closed or gated path: the claim transaction succeeded at block 26,148,622 and nothing on the claim path reads a pause flag; the contract holds no ether and none of its own token, so nothing is locked in it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
