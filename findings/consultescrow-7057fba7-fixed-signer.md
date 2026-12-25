---
id: consultescrow-7057fba7-fixed-signer
format: 2
title: Provider's delivered work goes unpaid if the attestor takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the attestor's account takes real code; it can withhold its signature, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  name: ConsultEscrow
  code: verified
  code_url: https://etherscan.io/address/0x7057fba75ca88b8ef43564be3244bdd7163de04d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Deploy an escrow that checks an attestor with real code through ERC-1271 before the attestor's account takes
  real code.
evidence_level: source
checks:
- id: src-open-fn
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 28
  has: function open(bytes32 jobId, address provider, address attestor, uint256 deadline) external payable {
  says: open is external payable and takes no sender restriction, so any address can open a job
  for:
  - evidence-3
- id: src-open
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 33
  has: jobs[jobId] = Job(msg.sender, provider, attestor, msg.value, deadline, Status.Open);
  says: open stores the job's attestor when the job is created
  for:
  - evidence-1
  - what
- id: src-zero
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 31
  has: require(provider != address(0) && attestor != address(0), "zero addr");
  says: open refuses a zero attestor, so an empty recovery cannot match
  for:
  - what
- id: src-release
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  lines:
  - 44
  - 48
  has: require(_recover(commitmentHash, signature) == j.attestor, "bad attestor sig");
  says: release requires the recovered address to equal the job's attestor
  for:
  - evidence-1
  - justification
  - what
- id: src-nocaller
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  lines:
  - 44
  - 54
  has: function release(bytes32 jobId, bytes32 resultHash, bytes calldata signature) external {
  says: release is external and takes no sender restriction, so any address may send it
  for:
  - notes
- id: src-pay
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  lines:
  - 49
  - 51
  has: '(bool ok, ) = j.provider.call{value: amt}("");'
  says: a passing release marks the job Released and pays the provider
  for:
  - justification
  - what
- id: src-refund
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  lines:
  - 59
  - 64
  has: '(bool ok, ) = j.consumer.call{value: amt}("");'
  says: after the deadline refund pays the consumer
  for:
  - what
- id: src-recover
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 77
  has: return ecrecover(ethHash, v, r, s);
  says: the signer is recovered with ecrecover only, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: src-prefix
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 76
  has: bytes32 ethHash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash));
  says: the signed commitment uses the EIP-191 personal_sign prefix
  for:
  - notes
- id: src-delivered
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 38
  has: /// @param resultHash keccak256 of the delivered result (the WYRIWE result hash)
  says: the source documents resultHash as the hash of the delivered result
  for:
  - justification
- id: src-commit
  source: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  file: src/ConsultEscrow.sol
  line: 47
  has: bytes32 commitmentHash = keccak256(abi.encode(jobId, resultHash));
  says: release recomputes the signed commitment from the job id and result hash
  for:
  - notes
- id: no-1271
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
- id: no-1271-legacy
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
- id: no-setattestor
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: setAttestor(address)
  absent: true
  says: the runtime code has no setAttestor(address) function
  for:
  - action
  - justification
  - what
- id: no-updateattestor
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: updateAttestor(address)
  absent: true
  says: the runtime code has no updateAttestor(address) function
  for:
  - action
  - justification
  - what
- id: no-setsigner
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner(address) function
  for:
  - action
  - justification
  - what
- id: no-owner
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: owner()
  absent: true
  says: the runtime code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo(address) function
  for:
  - action
  - justification
- id: attcode
  code: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  is: empty
  says: the recorded job's attestor has no code at the block
  for:
  - evidence-1
  - evidence-2
  - what
- id: attnonce
  nonce: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  is: 10
  says: the attestor has sent 10 transactions, so it is a live account
  for:
  - notes
- id: job
  call: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  fn: jobs(bytes32)(address,address,address,uint256,uint256,uint8)
  args:
  - '0x4d4a6265482fb3f6e2d4f7cb419cf507bcac2e28678493f30ef5747c20edeec4'
  is:
  - '0x0aB705B9734CB776A8F5b18c9036c14C6828933F'
  - '0xFf9a176577Fb42b6bc9c19fd05a241e8fCd0ca14'
  - '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  - 200000000000000
  - 1784390501
  - 2
  says: the recorded job is Released; its attestor and provider are distinct
  for:
  - evidence-1
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: open-log
  logs: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  topic: '0x8e2af0447770a993a2618541714ed1c8008ee1847d2731e39ef63b714e6d1ff8'
  from: 25560352
  to: 25560352
  count: 1
  has: '0x4d4a6265482fb3f6e2d4f7cb419cf507bcac2e28678493f30ef5747c20edeec4'
  says: the Opened event for this job was emitted at block 25,560,352
  for:
  - evidence-3
- id: release-log
  logs: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  topic: '0x663f64891c2ac78fab8caeb1048364c51e6946d12f34e3431f7ced91032c1eb5'
  from: 25560358
  to: 25560358
  count: 1
  has: '0x4d4a6265482fb3f6e2d4f7cb419cf507bcac2e28678493f30ef5747c20edeec4'
  says: the Released event for this job was emitted at block 25,560,358
  for:
  - evidence-2
  - evidence-3
- id: release-tx
  tx: '0xc75dbf3a465e89555e0d6121c446142d3a66ad44cce02935a15cd43696638bf4'
  to: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  ok: true
  says: the release transaction called this contract and succeeded
  for:
  - evidence-2
- id: nonce-before
  nonce: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  at: 25560357
  is: 8
  says: the attestor's nonce was 8 just before the release block
  for:
  - evidence-2
- id: nonce-after
  nonce: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  at: 25560358
  is: 9
  says: the attestor's nonce rose to 9 in the release block
  for:
  - evidence-2
- id: anycall
  call: '0x7057fba75ca88b8ef43564be3244bdd7163de04d'
  data: '0x142f178c4d4a6265482fb3f6e2d4f7cb419cf507bcac2e28678493f30ef5747c20edeec42b97d65319d8f1c4127131e09f165e8903f82ef592193b144083ca277911383600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041033e6129fbc16b395e86890b510207a423f9df402b9e778589a614938f9b777871f838b2a072f6307910160f2e3fcc5babd82b01948af69e4b9b15db235f87c81c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  at: 25560357
  is: 0x
  says: release succeeds for a sender other than the attestor, so the attestor is not the only sender
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for real code and keeps EIP-7702 delegations
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7057fba7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15 is wrong; the provider delivers before the attestor signs the commitment over
    the delivered result''s hash (what-2, src-delivered) and the attestor can withhold the signature without migrating,
    so step 2 does not apply and this is a PQ-17 migration notice (as the settled SimpleDexLockV2 cards and the
    Robonomics liability), not a rated PQ-15 finding; severity: CRITICAL is wrong; as a PQ-17 migration notice it
    is INFORMATIONAL (the attestor does not lose and can already withhold the  (the card was edited after this answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ConsultEscrow pays the provider on release(jobId, resultHash, signature) when ecrecover equals the
    job''s attestor; open names the attestor and no function replaces it. PQ-17 INFORMATIONAL funds-loss notice,
    unfixed third-party: the attestor signs the delivered result''s commitment and release checks it; if the attestor''s
    account takes real code, release fails and the provider is unpaid while the consumer refunds after the deadline;
    the attestor loses nothing. Reader correction per the refuter: the author''s PQ-15 CRITICAL move fails patterns.md
    step 2 (the provider delivers before the attestor signs, so it did not act on a signature it already held, and
    the attestor can withhold the signature without migrating, the RobotLiability rule); the card is back to PQ-17
    fixed-signer, INFORMATIONAL, unfixed third-party, with the justification and action rewritten for a migration
    notice. Wording correction before filing: check descriptions, evidence and notes reworded.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: release recovers with ecrecover and requires the job's stored attestor, set at open and never replaced; the attestor signs the delivered result's commitment, so it can withhold without migrating (PQ-17 notice, not PQ-15); unfixed third-party; $0 held."
  claims: "f3b14a33c602f6bb573ea0208b83308c0cbd02092a63171939c580a268497b02"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "b954b9735dc1e9d42a3c4085299a52d59b853c040598054cea6e8c1509e368a0"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 29 checks and header facts re-ran ok, no other card covers this issue; the provider is unpaid and no update frees the payment: CRITICAL by R3/R4."
  claims: "b954b9735dc1e9d42a3c4085299a52d59b853c040598054cea6e8c1509e368a0"
related: []
---

## What happens

ConsultEscrow pays a provider when ECDSA recovers the job's attestor. The consumer names the attestor at open; no function replaces it. If the attestor's account takes real code, release fails and the provider is unpaid; the consumer refunds after the deadline. EIP-7702 delegations still recover.

## Evidence

- [release](https://etherscan.io/address/0x7057fba75ca88b8ef43564be3244bdd7163de04d#code) recovers the signer with ECDSA and requires it to equal the job's stored attestor, which open sets and no function replaces; that account has no code at the block.
- The [attestor](https://etherscan.io/address/0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a) has no code at the block and sent the [release](https://etherscan.io/tx/0xc75dbf3a465e89555e0d6121c446142d3a66ad44cce02935a15cd43696638bf4) itself.
- The [contract](https://etherscan.io/address/0x7057fba75ca88b8ef43564be3244bdd7163de04d#readContract) holds no ETH at the block; the job opened at block 25,560,352 is released, and any address can open a new job.

## Reviewer notes

### Mechanism

open (ConsultEscrow.sol 28-35) stores a job with its attestor (line 33) and refuses a zero attestor (line 31). release (lines 44-54) accepts a call from any address: it recomputes commitmentHash = keccak256(abi.encode(jobId, resultHash)) (line 47), calls _recover (68-78) with the EIP-191 prefix (line 76) and ecrecover(ethHash, v, r, s) (line 77), and requires the result to equal j.attestor (line 48). On a match it sets Released (line 49) and pays j.provider (line 51); otherwise it reverts, status stays Open, and after the deadline refund (57-66) pays j.consumer (line 63). The verified source has no owner, setter or upgrade, and neither ERC-1271 selector is in the code. The provider delivers the result before the attestor signs its commitment (line 38 calls resultHash the hash of the delivered result), so the attestor can withhold the signature without migrating (a migration notice, not PQ-15). Under EIP-8151 an account with real code recovers no address, so release fails and the provider is unpaid; the consumer can refund; the vouch does not help because the provider sends release and cannot make the attestor's account vouch. At the block the job 0x4d4a…eec4 is Released, its attestor 0x85Fa…6Bf1A has no code and nonce 10, and the contract holds no ETH; any address can open a new job.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: neither isValidSignature selector is in the code, and _recover calls ecrecover only (line 77).
- Ruled out: a function that replaces the attestor: the only writes to jobs are open (line 33), release (line 49) and refund (line 61); no owner, upgrade, setAttestor, updateAttestor or setSigner.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin (line 77), which forwards all gas; the recorded release succeeded and no replay of this contract is listed.
- Ruled out: a direct path to the provider's payment without the signature: release is the only function that pays the provider (line 51); refund pays only the consumer (line 63).
- Ruled out: PQ-15: the provider delivers before the attestor signs the commitment, so it did not act on a signature it already held, and the attestor can withhold the signature without migrating; patterns.md step 2 makes this a migration notice (the RobotLiability rule).
- Ruled out: the attestor's account with code at the block: code is empty and nonce 10; the contract holds no ETH and the job is Released, but open accepts a call from any address.
- Ruled out: a closed path: open is permissionless, the contract holds no ETH and the job is Released, but a new job would face the same fixed attestor; the attestor account is code-free and presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
