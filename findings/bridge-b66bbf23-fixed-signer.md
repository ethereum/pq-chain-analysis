---
id: bridge-b66bbf23-fixed-signer
format: 2
title: "zkFair bridge users' tokens lock if its one fixed key takes real code"
status: confirmed
severity: HIGH
justification: "If the key takes real code, users' transfers here lock; no function replaces it, and only the admin Safe can pay them."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Pay users out with adminWithdraw, or move the bridge to a new deployment, before the MPC key's address takes real code."
evidence_level: source
checks:
- id: handler-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xb10f60b4ea978ca02afbac57fa84907e8439766e"
  is: 201503479
  says: "the bridge's handler holds 201.50 USDC"
  for:
  - what
  - justification
  - notes
- id: handler-zkf
  call: "0xa1a52e35bf516edbd166d9a1b0097cbf11483a5d"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xb10f60b4ea978ca02afbac57fa84907e8439766e"
  is: 6886442073938515999999999988
  says: "it also holds 6.9 billion ZKF"
  for:
  - what
  - notes
- id: admin-pays
  call: "0xb66bbf236ce102a1de692f2a034b9db245986671"
  data: "0xbd2a1820000000000000000000000000b10f60b4ea978ca02afbac57fa84907e8439766e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000c02b2f7"
  from: "0xcd14be1959928bb8c160d11817e2be2129e2f25f"
  is: "0x"
  says: "the admin Safe can send the handler's USDC to any address"
  for:
  - what
  - justification
  - action
  - notes
- id: stranger-refused
  call: "0xb66bbf236ce102a1de692f2a034b9db245986671"
  data: "0xbd2a1820000000000000000000000000b10f60b4ea978ca02afbac57fa84907e8439766e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000c02b2f7"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "nobody else can"
  for:
  - notes
- id: safe-threshold
  call: "0xcd14be1959928bb8c160d11817e2be2129e2f25f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the admin is a Safe that needs three signatures"
  for:
  - justification
  - notes
- id: safe-nonce
  call: "0xcd14be1959928bb8c160d11817e2be2129e2f25f"
  fn: "nonce()(uint256)"
  is: 18
  says: "it has executed 18 transactions: a live admin"
  for:
  - justification
  - notes
- id: exec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: if (!verify(proposals, signature)) revert InvalidProposalSigner();
  says: execution needs the MPC signature
  line: 322
  for:
  - what
- id: rec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: return signer == _MPCAddress;
  says: the recovered signer must equal the MPC address
  lines:
  - 424
  - 428
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: a set MPC key cannot be replaced
  lines:
  - 364
  - 367
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mpc
  call: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  fn: _MPCAddress()(address)
  is: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  says: the MPC key's address
  for:
  - action
  - what
- id: mpccode
  code: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  is: empty
  says: the MPC address has no code
  for:
  - what
- id: setter
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  lines:
  - 364
  - 367
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: endKeygen sets the MPC key once and refuses to change it after
  for:
  - notes
- id: open-submit
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  lines:
  - 320
  - 320
  has: function executeProposals(Proposal[] memory proposals, bytes calldata signature) public whenNotPaused {
  says: executeProposals has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: safe-owners
  call: "0xcd14be1959928bb8c160d11817e2be2129e2f25f"
  fn: "getOwners()(address[])"
  is: ["0x4ea1f0f05e7484ee85a97303dc88c2df4288df3e", "0x44fb52eb2bddaf1c8b6d441e0b5dca123a345292", "0x689752c198f0cebe9993ee3e13af0e565c068c25", "0xa57c2b747193fe3f9cc8bea89103b7d76b8a0c70"]
  says: "the Safe has 4 owners"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-b66bbf23, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: zkFair bridge''s MPC key is fixed and its address must never take real code. zkFair''s bridge executes
    incoming transfers only with a proposal batch signed with ECDSA by its MPC key, 0xb2a2...9a0e. The key is set
    once and cannot be changed; if its address takes real code, every incoming transfer stops. An EIP-7702 delegation
    keeps working. Have the MPC key holders keep the key''s address free of real code; replacing the key needs a
    new bridge INFORMATIONAL PQ-17 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeProposals has no caller check (Bridge.sol:320) and endKeygen writes _MPCAddress once (lines 364-367); nothing replaces the key, so relayed transfers stop; liveness"
  claims: "f226dfa163da871d6d086cb7eff423c2de9bf325c8a4673823800386ea2958b7"
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm executeProposals needs the fixed MPC key's ECDSA signature, endKeygen refuses a second set, the handler holds 201.50 USDC and 6.9B ZKF, and a 3-of-4 Safe is admin."
  claims: "77d6fa7700005647e133d771a13633c241eacd5f7dbe9e9e8dec4f03209a6473"
---

## What happens

This bridge pays incoming transfers only when one key signs the batch, and nothing replaces that key once set. If its address takes real code, transfers stop: the USDC and ZKF its handler holds for users lock, and they can't make the key vouch. Only the admin Safe can still pay someone out.

## Evidence

- [verify](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) requires the ECDSA-recovered signer to equal _MPCAddress; endKeygen refuses to change a set key.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol lines 320-344) requires verify (lines 410-429), which recovers the EIP-712 signature over the batch with ECDSA and requires _MPCAddress. endKeygen (lines 364-370) sets _MPCAddress only while it is zero and reverts once set; refreshKey only emits an event. The bridge is not a proxy. Amended text: executeProposals takes any caller (open-submit); the key's code never runs there to vouch, and only endKeygen (setter) writes the key, once.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): users deposit into the handler and are paid from it only on the key's signature. The admin Safe (three signatures) can send a handler's tokens to any address with adminWithdraw: an update path, not a way out users can take.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify uses ECDSA recover only (line 427).
- Ruled out: a replacement path: endKeygen reverts with MPCAddressIsNotUpdatable once the key is set (line 366).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-28: the admin Safe's owners are now read (#6034).
- 2026-12-29: the ZKF amount in a check corrected from million to billion (batch 23, #6034).
