---
id: consultescrow-a01b54fa-signature-rechecked
format: 2
title: Escrow leaves a provider unpaid once the job's attestor takes real code
status: confirmed
severity: CRITICAL
justification: 'No upgrade path: a provider who delivered goes unpaid once the job''s attestor takes real code.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  name: ConsultEscrow
  code: verified
  code_url: https://etherscan.io/address/0xa01b54fa6970f774071d8e43754e34ee8d568ef8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Deploy a new escrow that checks an attestor with real code through ERC-1271, and tell consumers and providers
  to use it.
evidence_level: source
checks:
- id: open
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 33
  has: jobs[jobId] = Job(msg.sender, provider, attestor, msg.value, deadline, Status.Open);
  says: open records the consumer, provider, attestor, amount and deadline of a job
  for:
  - evidence-3
  - what
- id: open-nonzero
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 31
  has: require(provider != address(0) && attestor != address(0), "zero addr");
  says: open requires the job's provider and attestor to be non-zero addresses
  for:
  - what
- id: sig-check
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 43
  has: require(_recover(commitmentHash, signature) == j.attestor, "bad attestor sig");
  says: release requires the recovered signer to equal the job's attestor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 72
  has: return ecrecover(ethHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: pays-provider
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 46
  has: '(bool ok, ) = j.provider.call{value: amt}("");'
  says: a passing release sends the job's amount to the provider
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: refund
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  lines:
  - 52
  - 60
  has: require(block.timestamp >= j.deadline, "before deadline");
  says: refund requires the job's deadline to have passed
  for:
  - evidence-2
- id: refund-pay
  source: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  file: src/ConsultEscrow.sol
  line: 58
  has: '(bool ok, ) = j.consumer.call{value: amt}("");'
  says: refund sends the job's amount to the consumer
  for:
  - evidence-2
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-shift
  bytecode: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for:
  - evidence-2
- id: no-proxy
  storage: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: no-upgrade2
  selector: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-3
  - justification
- id: no-owner
  call: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: owner()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the contract answers no owner() call
  for:
  - justification
- id: code
  code: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  is: contract
  bytes: 1895
  says: the address holds the 1,895-byte contract
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  is: '0'
  says: the contract's ETH balance is 0 at the block
  for:
  - evidence-3
- id: release-ok
  call: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: release(bytes32,bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x00000000000000000000000000000000000000000000000000000000000000aa'
  - '0xba1f20ea9ec41d1746ce2026e16918c2ca99a8d7de5961136b5149ba86d2fd847f5fd938ec763f05036f8d432692221040a70d59fe8b7f10625bf5e89bae0b141b'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa01b54fa6970f774071d8e43754e34ee8d568ef8':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7e': '0x000000000000000000000000000000000000000000000000000000000000beef'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e82': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with an open job stubbed in, release accepts the attestor's signature and completes
  for:
  - notes
- id: release-bad
  call: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: release(bytes32,bytes32,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x00000000000000000000000000000000000000000000000000000000000000aa'
  - '0x959810ca55b986a830e1be016ca71b55904c21d4263bce8474a03b15f46cf0ba613e40f3afe422186d7d742e671504b6b8a74a58066d5fc63839fd1c237bd5631b'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa01b54fa6970f774071d8e43754e34ee8d568ef8':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7e': '0x000000000000000000000000000000000000000000000000000000000000beef'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e82': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: bad attestor sig
  says: the same call with another key's signature reverts bad attestor sig
  for:
  - notes
- id: refund-after
  call: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: refund(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa01b54fa6970f774071d8e43754e34ee8d568ef8':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7e': '0x000000000000000000000000000000000000000000000000000000000000beef'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e82': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e81': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the deadline past, refund completes
  for:
  - notes
- id: refund-before
  call: '0xa01b54fa6970f774071d8e43754e34ee8d568ef8'
  fn: refund(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xa01b54fa6970f774071d8e43754e34ee8d568ef8':
      stateDiff:
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7d': '0x000000000000000000000000000000000000000000000000000000000000dead'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7e': '0x000000000000000000000000000000000000000000000000000000000000beef'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e7f': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e82': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xada5013122d395ba3c54772283fb069b10426056ef8ca54750cb9bb552a59e81': '0x00000000000000000000000000000000000000000000000000000002540be400'
  reverts_with: before deadline
  says: before the deadline, refund reverts before deadline
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code and lets only its own code vouch
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa01b54fa, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: ConsultEscrow locks a consumer''s ETH in open() naming a provider and an attestor; release() recovers
    the attestor''s ECDSA signature over the result commitment and pays the provider, and refund() returns the ETH
    to the consumer after the deadline without a signature. Moved from fixed-signer to signature-rechecked, PQ-15,
    CRITICAL, funds-loss: the provider delivers and holds the attestor''s signed commitment, and release() re-checks
    it on chain; real code at the attestor makes ecrecover return nothing, release reverts, and the provider goes
    unpaid while the consumer can refund after the deadline. The attestor is set per job at open and has no cancel
    path, and the contract has no proxy, upgrade, owner or ERC-1271 path. The refuter agreed that PQ-15 fits; no
    corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release re-checks the job attestor's ecrecover signature over the result commitment and pays the provider; the provider delivered and holds the signed commitment, and real code at the attestor makes release revert while the contract has no upgrade, owner or ERC-1271 path, so the provider loses payment (PQ-15, CRITICAL, funds-loss)."
  claims: "cf6403b33479cfedacfa76be423ea58966219c2cec03cdd76e3b7d8678604254"
related: []
---

## What happens

An escrow pays the provider when the job's attestor signs the result commitment; release() recovers the signer with ecrecover against that attestor. With real code at the attestor, release reverts and the provider goes unpaid. Only the attestor's own code could vouch; the provider cannot force it.

## Evidence

- [The verified source](https://etherscan.io/address/0xa01b54fa6970f774071d8e43754e34ee8d568ef8#code) recovers the signer with ecrecover (line 72), requires it to equal the job's attestor (line 43), and pays the provider (line 46).
- [The same source](https://etherscan.io/address/0xa01b54fa6970f774071d8e43754e34ee8d568ef8#code) has no ERC-1271 path, and its refund returns the payment to the consumer once the deadline passes (lines 52-60).
- [The contract](https://etherscan.io/address/0xa01b54fa6970f774071d8e43754e34ee8d568ef8#code) is not a proxy, has no upgrade function, and its ETH balance is 0 at the block, so no job is open.

## Reviewer notes

### Mechanism

open (lines 28-35) requires a nonzero provider and attestor and msg.value > 0, and stores Job(msg.sender, provider, attestor, msg.value, deadline, Open). release (40-49) requires status Open and require(_recover(commitmentHash, signature) == j.attestor, "bad attestor sig"); _recover (63-73) requires a 65-byte signature, builds the EIP-191 digest of commitmentHash and returns ecrecover(ethHash, v, r, s). On a match release marks the job Released and sends its amount to the provider; release has no caller restriction and no deadline check. refund (52-61) marks the job Refunded and sends its amount to the consumer once block.timestamp >= j.deadline. There is no other external function, no owner or admin, and the EIP-1967 implementation slot is 0. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so an attestor that takes real code makes release revert with "bad attestor sig"; the contract never calls the attestor and has no ERC-1271 path, so only the attestor's own code could vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with real code: release and _recover use only ecrecover (lines 40-49, 63-73), and the runtime code holds no ERC-1271 selector.
- Ruled out: a function that replaces the attestor or upgrades the contract: the verified source has only open, release and refund (lines 28-61); the EIP-1967 implementation slot is 0, no upgradeTo or upgradeToAndCall selector appears, and owner() reverts.
- Ruled out: a way for the attestor to take the payment back without migrating: no cancel or revoke function exists; refund pays the consumer after the deadline, and release has no deadline check, so a valid signature still pays the provider after the deadline until the consumer refunds first.
- Ruled out: a direct path for the provider: release is the only function that pays the provider, and it requires the attestor's recovered signature.
- Ruled out: an open job at the block: the ETH balance is 0, open requires msg.value > 0, and only release or refund sends ETH; any open job would leave its amount in the contract.
- Ruled out: use before the block: the Opened logs were not read; the finding does not depend on any job being open, since open() takes a new job id.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
