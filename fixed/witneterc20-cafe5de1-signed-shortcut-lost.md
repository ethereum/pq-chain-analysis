---
id: witneterc20-cafe5de1-signed-shortcut-lost
format: 2
title: WIT holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost, and only for a holder that moves its account to real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  name: WitnetERC20
  project: witnet
  code: verified
  code_url: https://etherscan.io/address/0xcafe5de18756817d98f4603f6828397406d4cafe#code
  copies: 1
  upgradeable: config-only
  admin: '0xd53ca9d1d8b5590ed45288e7e4bd41f4aef4a721'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: project/contracts/WitnetERC20.sol
  line: 24
  has: contract WitnetERC20
  says: the verified contract is named WitnetERC20
  for:
  - name
- id: team
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: project/contracts/WitnetERC20.sol
  line: 23
  has: info@witnet.foundation
  says: the verified source names the Witnet Foundation as its security contact
  for:
  - project
- id: permit-recover
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: the recovered signer must be the holder, and then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 50
  - 57
  has: if (block.timestamp > deadline) {
  says: permit's only other guards are the deadline and the holder's nonce
  for:
  - what
- id: approve
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: totalSupply()(uint256)
  args: []
  is: '29129741911995112'
  says: the token has a supply in circulation at the block
  for:
  - what
- id: mint
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: project/contracts/WitnetERC20.sol
  line: 485
  has: _mint(_evmRecipient, _value);
  says: tokens are minted to the recipient of each wrapped Witnet transfer
  for:
  - whose
- id: own-balance
  call: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcafe5de18756817d98f4603f6828397406d4cafe'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - whose
- id: curator-balance
  call: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd53ca9d1d8b5590ed45288e7e4bd41f4aef4a721'
  is: '0'
  says: the curator holds none of the supply
  for:
  - whose
- id: curator
  call: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: curator()(address)
  args: []
  is: '0xd53ca9d1d8b5590ed45288e7e4bd41f4aef4a721'
  says: the curator, who can change the token's settings
  for:
  - admin
- id: curator-setters
  source: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  file: project/contracts/WitnetERC20.sol
  lines:
  - 323
  - 330
  has: function settleBridge(address _newBridge)
  says: the curator can change settings such as the bridge, not the code
  for:
  - upgradeable
- id: no-proxy
  storage: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0xcafe5de18756817d98f4603f6828397406d4cafe'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cafe5de1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Permit ECDSA-only and live; a holder that takes real code keeps approve. PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WitnetERC20: permit ECDSA-only and live; approve works; config-only curator cannot touch permit. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "8c354448d9db6d51ff6b291aa97e125b55253b9896fcb49ce1dcca2e6f2e5f2b"
related: []
---

## What happens

The Witnet (WIT) token lets a holder approve a spender by an ECDSA-signed permit. The path is live: permit checks only the deadline, the nonce and the signer, and no pause flag. A holder whose account takes real code loses permit and can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcafe5de18756817d98f4603f6828397406d4cafe#code) recovers the signer with ECDSA and requires it to be the holder; approve takes no signature.

## Reviewer notes

### Mechanism

WitnetERC20 inherits OpenZeppelin 5.4.0 ERC20Permit. permit (ERC20Permit.sol lines 42-65) rejects an expired deadline, builds the EIP-712 digest with the owner's next nonce, recovers the signer with ECDSA.recover (ecrecover) and requires it to equal the owner, then approves. No ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve (ERC20.sol lines 120-124) sets the allowance for msg.sender with no signature, so the same act stays open by a direct call. The code is not a proxy and has no upgrade function, so the permit path cannot be changed. The curator (an EOA at the block) can pause bridge, burns and mints, set the bridge and other settings; none of these touches permit or approve. Supply is minted by reportWitOracleQueryResult to the EVM recipient of each wrapped Witnet transfer, so it is held by users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 42-65).
- Ruled out: a pause on permit: the pause flags guard only the bridge, wrap and unwrap; permit reads none, and all three are false at the block.
- Ruled out: another recovery in this code: the Witnet library's recoverEvmAddr is used by queryRelayer for pull reports, which this token does not call; pushDataReport verifies proofs inside the WitOracle contract, not here.
- Ruled out: a rated issue: no fixed gas amount for the recovery (ECDSA.recover uses the ecrecover builtin with all gas), and no replay is listed for this code.
- Ruled out: a privileged route: the curator could set a bridge address that calls crosschainBurn on any holder; it is not a signed path and is unrelated to EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
