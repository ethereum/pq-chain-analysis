---
id: axelarauthweighted-3d3c73e9-rotate-signer-before-migrating
format: 2
title: Axelar gateway operators must rotate out before their accounts take real code
status: confirmed
severity: HIGH
justification: Breaks only if operators move their accounts to real code; the operator set can rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  name: AxelarAuthWeighted
  code: verified
  code_url: https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f4495243837681061c4743b74b3eedf548d56a5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 852
impact: funds-locked
unfixed: third-party
action: Rotate an operator's address out with a signed operatorship transfer before that operator's account takes
  real code.
evidence_level: source
checks:
- id: authmod
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  is: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  says: the gateway's auth module is this address
  for:
  - what
- id: owner
  call: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  fn: owner()(address)
  is: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  says: the gateway owns this module
  for:
  - action
- id: validate
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 519
  has: bool allowOperatorshipTransfer = IAxelarAuth(authModule).validateProof(messageHash, proof);
  says: execute validates every batch here
  for:
  - what
- id: rotcmd
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  lines:
  - 553
  - 557
  has: if (!allowOperatorshipTransfer) continue;
  says: an operator-change command runs inside a batch signed by the current set
  for:
  - action
  - justification
  - what
- id: lock
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: contracts/AxelarGateway.sol
  line: 774
  has: IERC20(tokenAddress).safeTransferFrom(sender, address(this), amount);
  says: users' tokens are locked in the gateway
  for:
  - whose
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f4495243837681061c4743b74b3eedf548d56a5'
  is: '13227593661004'
  says: the gateway holds 13.2M USDC
  for:
  - whose
- id: recover
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 107
  has: signer != operators[operatorIndex]
  says: the recovered address is matched in the operator list
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  lines:
  - 111
  - 113
  has: if (weight >= threshold) return;
  says: the matched weights must reach the threshold
  for:
  - evidence-1
  - what
- id: ownerrot
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 51
  has: function transferOperatorship(bytes calldata params) external onlyOwner {
  says: the owner installs a new operator set
  for:
  - action
  - justification
- id: txto
  tx: '0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc'
  to: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  ok: true
  says: the replayed batch calls the gateway directly
  for:
  - evidence-2
- id: r8151b
  replay: '0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 alone
  for:
  - evidence-2
- id: rcode
  replay: '0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc'
  run: eip8151_signer_code
  ok: false
  says: it reverts with real code at its signer
  for:
  - evidence-2
  - what
- id: rdeleg
  replay: '0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with a delegation at its signer
  for:
  - what
- id: setter
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: 'contracts/AxelarGateway.sol'
  lines: [725, 725]
  has: 'function transferOperatorship(bytes calldata newOperatorsData, bytes32) external onlySelf {'
  says: 'the gateway changes operators only from itself, inside a batch the operators signed'
  for:
  - notes
- id: open-submit
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: 'contracts/AxelarGateway.sol'
  lines: [512, 512]
  has: 'function execute(bytes calldata input) external override {'
  says: 'execute has no caller check'
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: gov-upgrade
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: 'contracts/AxelarGateway.sol'
  lines: [435, 439]
  has: ') external override onlyGovernance {'
  says: 'only governance can upgrade the gateway, with optional setup params'
  for:
  - what
  - notes
- id: setup-operators
  source: '0x16c22cbdd77350b1ac88adda344f691c12f41960'
  file: 'contracts/AxelarGateway.sol'
  lines: [490, 499]
  has: 'IAxelarAuth(authModule).transferOperatorship(newOperatorsData);'
  says: 'setup run in an upgrade installs new operators on the auth module'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterB66b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AxelarAuthWeighted: operators can rotate a key out with a signed operatorship transfer; the lock
    point is a weight threshold: a rotate-signer notice, INFORMATIONAL (quantum exposure is the separate PQ-5 card).
    Re-rated MEDIUM to INFORMATIONAL. Refuter agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (AxelarGateway.sol:512) takes any caller; operators change only in a batch they sign (553-557, 725) or a governance upgrade's setup (435-499); signed commands move the tokens"
  claims: "a8d82019111040387821730afee82aad42144c4736acc6f2eb7fb23443a2a8c0"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; only a governance upgrade of the gateway installs new operators, so HIGH, not CRITICAL, by R3/R4."
  claims: "c2517666c24cc4d6c936ac559bae4723491fce986bea960e30e150a801392edf"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and header facts re-ran ok, no other card covers this issue; a governance upgrade of the gateway can install new operators, so only that update prevents the lock: HIGH by R3/R4."
  claims: "c2517666c24cc4d6c936ac559bae4723491fce986bea960e30e150a801392edf"
related: []
---

## What happens

The Axelar gateway runs each command batch only when ECDSA signatures of weighted operators reach the threshold; anyone submits it. An operator whose account takes real code cannot vouch; operators change in a batch they sign or in a governance upgrade's setup, so users' locked tokens can stay.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) recovers each signature with ECDSA and adds the matched operators' weights.
- A real [batch](https://etherscan.io/tx/0x738f34c2674c185f0c647f4ad525cd859d128a5fdb93fe6caf290ca9d52829fc) passes under EIP-8151 and reverts with real code at its signer.

## Reviewer notes

### Mechanism

The gateway's execute calls validateProof on this module for every batch. validateProof (lines 30-45) requires a stored operator set at most 15 rotations old and calls _validateSignatures (lines 91-119), which ECDSA-recovers each signature, matches it in the sorted operator list and adds weights until the threshold. transferOperatorship (line 51) is owner-only; the owner is the gateway, which runs an operator change in a batch signed by the current set or in the setup of a governance upgrade (gov-upgrade, setup-operators). No ERC-1271 path. Amended text: the gateway's execute takes any caller (open-submit); the operator's code never runs there to vouch, and transferOperatorship inside a batch the operators sign (setter) or a governance upgrade whose setup installs new operators (gov-upgrade, setup-operators) replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _validateSignatures only matches recovered addresses.
- Ruled out: a break with nobody migrating: real batches pass under EIP-8151 alone.
- Ruled out: the quantum-exposure finding on the same operators is filed separately (axelarauthweighted-3d3c73e9-operator-quorum).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: INFORMATIONAL to HIGH by R3/R4 (the owner, 2026-12-25), not CRITICAL: a governance upgrade of the gateway can install new operators, so only that update prevents the lock.
