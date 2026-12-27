---
id: axelarauthweighted-e3b83f79-weighted-signers
format: 2
title: Axelar auth module trusts operator ECDSA keys a quantum attacker could forge
status: confirmed
severity: HIGH
justification: "Unused today; if governance brings it back, forged keys pay out the gateway. Only 32 operators can pass a fix."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  name: AxelarAuthWeighted
  project: axelar
  code: verified
  code_url: https://etherscan.io/address/0xe3b83f79fbf01b25659f8a814945ab82186a8ad0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f4495243837681061c4743b74b3eedf548d56a5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8425
impact: funds-loss
action: "Don't return the gateway to this module; its next module should check post-quantum signatures."
evidence_level: executed
checks:
- id: c1
  source: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: each signer is recovered with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: c2
  source: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  file: contracts/ECDSA.sol
  line: 63
  has: if ((signer = ecrecover(hash, v, r, s)) == address(0)) revert InvalidSignature();
  says: recover uses ecrecover
  for:
  - evidence-3
  - justification
  - what
- id: vp
  source: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  file: contracts/auth/AxelarAuthWeighted.sol
  has: _validateSignatures(messageHash, operators, weights, threshold, signatures);
  line: 42
  says: validateProof checks the proof's signatures
  for:
  - evidence-1
  - what
- id: thr
  source: '0xe3b83f79fbf01b25659f8a814945ab82186a8ad0'
  file: contracts/auth/AxelarAuthWeighted.sol
  has: if (weight >= threshold) return;
  line: 113
  says: proof accepted once signer weight reaches threshold
  for:
  - evidence-2
  - what
- id: "now"
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  fn: "authModule()(address)"
  is: "0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0"
  says: "the gateway uses another module at the block"
  for: [what, evidence-1, notes]
- id: "old-names"
  call: "0x99b5fa03a5ea4315725c43346e55a6a6fbd94098"
  fn: "authModule()(address)"
  is: "0xe3b83f79fbf01b25659f8a814945ab82186a8ad0"
  says: "the gateway's previous implementation names this module"
  for: [what, evidence-1, notes]
- id: "back"
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  data: "0xa3499c7300000000000000000000000099b5fa03a5ea4315725c43346e55a6a6fbd940987d8ba71c940fc633465d77bc7c2b2d7c4d7fcc0d397d8f699d0345fcad13621600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7acbae6cba67d78aaf69e47000884ae00f9b2525"
  is: "0x"
  says: "Axelar's governance can upgrade the gateway back to that implementation"
  for: [what, evidence-1, justification, notes]
- id: "back-other"
  call: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  data: "0xa3499c7300000000000000000000000099b5fa03a5ea4315725c43346e55a6a6fbd940987d8ba71c940fc633465d77bc7c2b2d7c4d7fcc0d397d8f699d0345fcad13621600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xb56f932c"
  says: "the same call from another account is refused"
  for: [notes]
- id: "owner"
  call: "0xe3b83f79fbf01b25659f8a814945ab82186a8ad0"
  fn: "owner()(address)"
  is: "0x4f4495243837681061c4743b74b3eedf548d56a5"
  says: "the gateway still owns this module"
  for: [notes]
- id: op-set
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26699848
  to: 26699848
  has: '0x00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000480000000000000000000000000000000000000000000000000000000000000df080000000000000000000000000000000000000000000000000000000000000020'
  says: the operator set stored at block 26,699,848 has 32 members and a threshold of 57,096
  for:
  - justification
  - notes
- id: op-set-current
  logs: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  topic: '0x05b53362d4afea7533e835bd99f6c0f2c251e2f08b5c461734829516519dd5ac'
  from: 26699849
  count: 0
  says: no other set was stored up to the finding's block, so those 32 operators sign the batches
  for:
  - justification
  - notes
- id: gw-governance
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: only AxelarServiceGovernance can upgrade the gateway to another auth module
  for:
  - justification
  - action
  - notes
- id: gov-by-operators
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: a governance proposal reaches Ethereum only as a call the gateway approved, in a batch the operators signed
  for:
  - justification
  - notes
- id: gov-operator
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 79
  - 82
  has: 'if (!operatorApprovals[proposalHash]) revert NotApproved();'
  says: the governance's own operator account runs only proposals approved that way
  for:
  - justification
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (gateway and both auth modules from Sourcify, historical authModule reads, gateway escrow)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authModule() is 0x3d3c73e9, the previous implementation names this module, governance's upgrade back passes and another account's is refused; the signature path is ecrecover to a weight threshold"
  claims: "e00b9102385d2dc0477b5ca596e2c9ffcdbb684ca2a3afadd940db9e666b3da4"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 14 checks re-ran ok at block 26,700,000: dormant old auth module, still ECDSA weighted operators; governance can restore it, and governance proposals arrive in batches the 32 operators sign."
  claims: "4df0f7e39a10b5db6fe858efbfc888fed4850414d9467b2b028340eeaac7b667"
related: []
---

## What happens

This module checked the command batches of Axelar's Ethereum gateway until block 26,395,170, by recovering ECDSA signatures of weighted operators. The gateway uses a newer module now, but governance can bring this one back. Forged operator keys would then pay out the gateway.

## Evidence

- The [gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5)'s [previous implementation](https://etherscan.io/address/0x99b5fa03a5ea4315725c43346e55a6a6fbd94098#code) names this module; an upgrade back to it by Axelar's governance passes in a simulation.
- [_validateSignatures](https://etherscan.io/address/0xe3b83f79fbf01b25659f8a814945ab82186a8ad0#code) recovers each signer with ECDSA and accepts the proof once the summed weight reaches the threshold.
- [recover](https://etherscan.io/address/0xe3b83f79fbf01b25659f8a814945ab82186a8ad0#code) returns the signer from ecrecover.

## Reviewer notes

### Mechanism

validateProof (line 30) decodes operators, weights, threshold and signatures. It looks up the epoch of the operator-set hash and rejects sets older than OLD_KEY_RETENTION (16) epochs (line 40). It then calls _validateSignatures (line 42). That function calls ECDSA.recover(messageHash, signatures[i]) for each signature (line 105). ECDSA.recover ends in ecrecover (ECDSA.sol line 63). Each recovered signer is matched against the sorted operator list, and the function returns once the summed weight reaches the threshold (line 113). transferOperatorship (line 51) is onlyOwner, and the owner is the gateway. The gateway runs it when a command carries a valid proof, so a forged quorum can also install new operators. Anyone who derives operator private keys from their public signatures passes this check.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Dormant: the gateway's authModule() is 0x3d3c73e9 since tx 0x412a5698 (block 26,395,170), so nothing asks this module now and it guards no money. It isn't closed: the upgrade back was simulated from governance 0x7acbae6c, and refused from another account.
- Ruled out: The module holds no funds itself.
- Ruled out: Rotating ECDSA operators does not remove the exposure.
- Rated HIGH: the only fix is an upgrade by Axelar's governance, whose proposals arrive in batches the forgeable operators sign. The set has 32 operators and at least 19 must sign, more than ten independent parties (the owner's census ruling, #5330, 2026-12-26).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: marked dormant (the lead, #209, 2026-12-25): the gateway left this module, and governance can bring it back; both read at block 26,700,000.
- 2026-12-26: MEDIUM to HIGH (step 2): the operators whose keys are forgeable are the only ones who can pass the fix, and they are 32.
