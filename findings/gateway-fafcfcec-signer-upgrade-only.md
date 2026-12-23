---
id: gateway-fafcfcec-signer-upgrade-only
format: 2
title: Gateway refuses results if its built-in signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Results need one key set in the code; callers cannot make it vouch, and only a proxy upgrade replaces
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e#code
  proxy_of: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddc6d94d9f9fbb0524f069882d7c98241040472e'
value:
  usd: 1
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the gateway to a new signer address before the key at 0x88e43F40 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 122
  has: return ecrecover(_signedMessageHash, v, r, s);
  says: recoverSigner calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 437
  has: recoverSigner(packetHash, _info.packet_signature) != secret_gateway_signer_address
  says: postExecution reverts unless the packet signature recovers to secret_gateway_signer_address
  for:
  - evidence-1
  - justification
  - what
- id: constant
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 20
  has: address constant secret_gateway_signer_address = 0x88e43F4016f8282Ea6235aC069D02BA1cE5417aB;
  says: the trusted signer is a compiled constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgradable-note
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 15
  has: Since contract is upgradeable, we can update these values as well with it.
  says: the source says the constants change by an upgrade
  for:
  - action
- id: anyone
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 408
  has: function postExecution(uint256 _taskId, string calldata _sourceNetwork, PostExecutionInfo calldata _info)
    external {
  says: postExecution is external with no caller check
  for:
  - justification
  - what
- id: callback
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  lines:
  - 442
  - 456
  has: address(_info.callback_address).call(
  says: a passing result marks the task completed and calls the callback address
  for:
  - what
- id: fee
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 299
  has: if (estimateRequestPrice(_info.callback_gas_limit) > msg.value) {
  says: requests pay a fee in ETH to the gateway
  for:
  - whose
- id: payout
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  lines:
  - 265
  - 266
  has: payable(owner()).transfer(address(this).balance);
  says: the owner takes the whole ETH balance
  for:
  - whose
- id: signer-empty
  code: '0x88e43f4016f8282ea6235ac069d02ba1ce5417ab'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: upgrade-fn
  selector: '0xddc6d94d9f9fbb0524f069882d7c98241040472e'
  fn: upgradeAndCall(address,address,bytes)
  says: the proxy's admin contract has upgradeAndCall
  for:
  - action
  - evidence-2
  - what
- id: admin-owner
  call: '0xddc6d94d9f9fbb0524f069882d7c98241040472e'
  fn: owner()(address)
  is: '0xf80acFEC31073b08966b5b4E3968CCA498F62075'
  says: the ProxyAdmin's owner is 0xf80acfec
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xf80acfec31073b08966b5b4e3968cca498f62075'
  is: 9
  says: the ProxyAdmin's owner has sent 9 transactions
  for:
  - action
  - evidence-2
- id: taskid
  call: '0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2'
  fn: taskId()(uint256)
  is: '2'
  says: taskId is 2; it starts at 1, so one task was created
  for:
  - what
- id: task1
  call: '0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2'
  fn: tasks(uint256)(bytes31,bool)
  args:
  - 1
  is:
  - '0x00973638cabd19daf76e8f3143844da1a6a0fea1ea8df5126cf193ce1aae88'
  - false
  says: task 1 is stored and not completed
  for:
  - what
- id: no-1271
  bytecode: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: init
  source: '0xf50c73581d6def7f911ac1d6d0d5e928691aaa9e'
  file: src/Gateway.sol
  line: 244
  has: taskId = 1;
  says: the initializer sets taskId to 1
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fafcfcec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Secret Network gateway proxy; PQ-17, INFORMATIONAL, unfixed: third-party. Anyone submits results
    signed by one key that is a constant in the code, and only an upgrade by the ProxyAdmin''s owner replaces it.
    The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postExecution requires recoverSigner to equal a constant (line 437, line 20) and has no caller gate; only ProxyAdmin.upgradeAndCall replaces the code."
  claims: "a37f0e25b3ca79b65678a47af759932263291e84fff0f3834d33a383b20301bd"
related: []
---

## What happens

The gateway delivers a task's result to its callback only if one address fixed in its code signed it. Anyone may submit a result; if that key's account takes real code, every result fails until the proxy admin installs new code. At the block one task was ever created, and it is still open.

## Evidence

- [postExecution](https://repo.sourcify.dev/contracts/full_match/1/0xf50c73581d6def7f911aC1D6d0d5e928691AAa9E/) requires the recovered packet signer to equal the constant secret_gateway_signer_address.
- [The proxy](https://etherscan.io/address/0xfafcfcec4e29e9b4ecc8c0a3f7df1011580eeef2#code) is upgraded through its ProxyAdmin, owned by an account with no code.

## Reviewer notes

### Mechanism

The proxy delegates to Gateway at 0xf50c7358. postExecution (open to any caller, no modifier) loads the task, rejects a completed one, checks the payload hash, rebuilds the packet hash and requires recoverSigner(packetHash, packet_signature) to equal the constant secret_gateway_signer_address (0x88e43F40, no code and nonce 0 at the block). recoverSigner calls the ecrecover precompile with all remaining gas. On a match it marks the task completed and calls the callback address. The key is a compiled constant, so no function replaces it; the source comment says an upgrade changes these values. The proxy admin is the ProxyAdmin 0xddc6d94d, whose owner 0xf80acfec is an account with no code that has sent 9 transactions; upgradeAndCall is present. taskId is 2, so one task was created; tasks(1) is not completed. Fees paid with send and requestRandomness stay in the contract and payoutBalance sends them to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation's code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a function that replaces the signer: the signer is a constant (line 20); only an upgrade changes it.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: send() recovers the user's own signature and compares it with the user named in the call; anyone may call send, so a user whose account vouches can send it itself. That is a separate notice, not this row's issue.
- Ruled out: the address is a live, initialized proxy (owner set, taskId 2), not an unused implementation.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
