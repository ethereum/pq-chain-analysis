---
id: withdrawmev-dd299791-fixed-signer
format: 2
title: WithdrawMEV stops withdrawals if its signer's account takes real code
status: confirmed
severity: HIGH
justification: "Payees get their block rewards only with this key's signature; only the owner's choice to pay them prevents a loss."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  name: WithdrawMEV
  code: verified
  code_url: https://etherscan.io/address/0xdd29979189e6f1211ed0eba4040671272239ea86#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1993
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay every payee out with ownerCallTxs before the signer's account takes real code; nothing in the contract replaces the signer."
evidence_level: source
checks:
- id: ecdsa
  source: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  file: WithdrawMEV.sol
  line: 1439
  has: return ECDSA.recover(prefixedProof, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  file: WithdrawMEV.sol
  line: 1421
  has: require(signer == operateSigner, "invalid signer");
  says: the recovered address must be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  file: WithdrawMEV.sol
  lines:
  - 1404
  - 1407
  has: operateSigner = signer;
  says: the constructor sets the signer; it is the only write of operateSigner in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  file: WithdrawMEV.sol
  lines:
  - 1514
  - 1533
  has: payable(to).sendValue(amount);
  says: withdrawMEV pays the signed amount to the signed address
  for:
  - what
- id: ownercall
  source: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  file: WithdrawMEV.sol
  lines:
  - 1463
  - 1487
  has: external whenNotPaused onlyRole(OWNER_ROLE)
  says: OWNER_ROLE holders can make arbitrary calls and ETH transfers from the contract
  for:
  - notes
- id: admin0
  call: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: OWNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: notpaused
  call: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: signer
  call: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  fn: operateSigner()(address)
  is: '0x229efE6DEE75A478Cd2B8ae7092c3697C05D4B6c'
  says: the stored signer at the block
  for:
  - notes
- id: signercode
  code: '0x229efe6dee75a478cd2b8ae7092c3697c05d4b6c'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: signernotowner
  call: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - '0x229efe6dee75a478cd2b8ae7092c3697c05d4b6c'
  is: 'false'
  says: the signer does not hold OWNER_ROLE
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd29979189e6f1211ed0eba4040671272239ea86'
  is: '1104232861792563836'
  says: the contract holds about 1.104 ETH
  for:
  - notes
- id: tx1
  tx: '0x44605631847df1a415e7ef1f078b31330593865355d55577ea0d7b9ea1f2908f'
  to: '0xdd29979189e6f1211ed0eba4040671272239ea86'
  ok: true
  says: a withdrawMEV call to this contract succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  file: "WithdrawMEV.sol"
  line: 1514
  has: "function withdrawMEV("
  says: "withdrawMEV doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: "owner-grants"
  logs: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 17042739
  to: 17042739
  count: 1
  has: "3d6b146626f158391984acbac89e6c63100482b8"
  says: "the deployment granted one role: OWNER_ROLE, to 0x3d6b1466"
  for:
  - notes
  - what
- id: "owner-holds"
  call: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e", "0x3d6b146626f158391984acbac89e6c63100482b8"]
  is: true
  says: "0x3d6b1466 still holds OWNER_ROLE"
  for:
  - notes
  - what
- id: "owner-code"
  code: "0x3d6b146626f158391984acbac89e6c63100482b8"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
  - what
- id: "owner-pays"
  call: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  data: "0x6ebcf9b3000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000f5305eff475727c"
  from: "0x3d6b146626f158391984acbac89e6c63100482b8"
  is: "0x"
  says: "the owner can pay the whole balance to any address, with no signature from the signer"
  for:
  - notes
  - what
  - justification
- id: "owner-only"
  call: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  data: "0x6ebcf9b3000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000f5305eff475727c"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "nobody else can"
  for:
  - notes
- id: funding
  tx: "0x7529f5d54f4c9ab941dc4572e84e4eccb437552e76db4d2bdba197d9d02c44f4"
  to: "0xdd29979189e6f1211ed0eba4040671272239ea86"
  ok: true
  says: "1.37 ETH came from 0x2990..., an account that receives block builders' payments; every payment out so far went to a signed payee"
  for:
  - whose
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WithdrawMEV (verified): withdrawMEV pays the signed amount only on an ECDSA signature by operateSigner,
    set once in the constructor with no setter; the signer (no code) holds no OWNER_ROLE. Moved rotate-signer-before-migrating
    LOW -> fixed-signer INFORMATIONAL PQ-17 (migration notice). Stale but never retired: not paused, holds about
    1.104 ETH, last known withdrawal at block 17,981,924. Candidate with questions: who holds OWNER_ROLE and whose
    the ETH is (logs). Reader corrections from the refuter (unsure): what-3 and the action no longer say the owner
    role can move the ETH (no live holder is shown), and whose is left empty.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawMEV requires ECDSA.recover == operateSigner (WithdrawMEV.sol:1421,1439), set only in the constructor (1406); signer has no code at the block"
  claims: "c43a2b2051eac833990792660176b95ea818bebb722a62a8099698e5cb30278a"
- who: "skylenet:T-01a2bde8-f984-75f4-bfa1-181262737cc4, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawMEV recovers constructor-set operateSigner with no setter/ERC-1271; owner 0x3d6b\u202682b8 can pay whole balance, others cannot."
  claims: "c5ab0e7bd42dc7d5705481c825328b0e0d3647d46ec4fedb28a01d7652581e03"
related: []
---

## What happens

WithdrawMEV holds block-builder payments for stakers and pays one out only on a withdrawal signed by one stored signer. If that signer's account takes real code, payees can't get their share and can't make it vouch. The owner can send the ETH anywhere, but payees can't make it.

## Evidence

- [withdrawMEV](https://etherscan.io/address/0xdd29979189e6f1211ed0eba4040671272239ea86#code) recovers the signature with ECDSA and requires it to be operateSigner, which only the constructor sets.
- [A withdrawal](https://etherscan.io/tx/0x44605631847df1a415e7ef1f078b31330593865355d55577ea0d7b9ea1f2908f) paid out on this signer's signature.

## Reviewer notes

### Mechanism

withdrawMEV (lines 1514-1533) hashes to, amount, orderId and expireTime, and calls verifySignature (1409-1426), which recovers the EIP-191 prefixed hash with ECDSA.recover (1439) and requires the result to equal operateSigner (1421), then sends the amount with sendValue. operateSigner is written only in the VerifySig constructor (1406); no function writes it and the contract is not a proxy. OWNER_ROLE holders can pause and call ownerCallTxs (1463-1487), arbitrary calls and ETH transfers. OWNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, which the constructor never grants, so no new owner can be added; the one holder, 0x3d6b1466 (granted at deployment, no code, never sent a transaction, so presumed live), can pay the whole balance to any address. At the block the contract is not paused, holds about 1.104 ETH, and the signer 0x229efe6d... has no code and nonce 0. Amended text: payees lose the signed withdrawal and can't make the key vouch; nothing replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH: only the live owner's own choice gets the ETH to them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature has none (lines 1409-1440).
- Ruled out: a setter for operateSigner: only the constructor writes it (line 1406); the old row filed this as a replaceable key.
- Ruled out: owner path as the signer's own direct path: the signer does not hold OWNER_ROLE (hasRole is false), so ownerCallTxs is another party's path, not the key holder's.
- Ruled out: retirement: not paused, holds ETH; last known withdrawal at block 17,981,924 and none in the last 90 days, so it is stale but never retired.
- Whose ETH: 2.861 ETH came in, in three payments from 0x29902918, which receives builders' payments for proposed blocks. 1.757 ETH went out, in six signed withdrawals to five payees. Nothing ever left by the owner's path. So the 1.104 ETH left is held for payees; no public list says who is still owed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: one live account holds OWNER_ROLE and can pay the ETH to anyone, so nothing locks (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and whose set to users: the ETH is held for payees, and the owner's choice to pay is no way out (census on #6039).
