---
id: fiattokenv3-fa99e789-signed-shortcut-lost
format: 2
title: EURK permit and transfer authorizations stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  name: FiatTokenV3
  code: verified
  code_url: https://etherscan.io/address/0x08ed36720987c86a195f404f7073cb534a20a15d#code
  proxy_of: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1046726f5311e721e1d532c9a59d654b339433a2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and transfer directly; signed permits and authorizations
  stop for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  says: the proxy's implementation slot holds FiatTokenV3
  for:
  - notes
- id: admin-slot
  storage: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x1046726f5311e721e1d532c9a59d654b339433a2'
  says: the proxy's admin slot is set
  for:
  - notes
- id: upgrade-fn
  source: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  file: project:/contracts/upgradeability/AdminUpgradeabilityProxy.sol
  line: 113
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the implementation
  for:
  - notes
- id: permit-recover
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v2/EIP2612.sol
  lines:
  - 80
  - 85
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered signer to equal the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-recover
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v2/EIP3009.sol
  lines:
  - 111
  - 117
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: a transfer authorization requires the recovered signer to equal the payer, then moves its tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/util/ECRecover.sol
  lines:
  - 70
  - 71
  has: address signer = ecrecover(digest, v, r, s);
  says: the recovery is the ecrecover precompile, and a zero result reverts
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/FiatTokenV1.sol
  lines:
  - 208
  - 218
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/FiatTokenV1.sol
  lines:
  - 272
  - 282
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-paused
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/FiatTokenV1.sol
  lines:
  - 208
  - 213
  has: whenNotPaused
  says: approve is closed while the token is paused
  for:
  - evidence-2
  - what
- id: permit-paused
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v2/FiatTokenV2.sol
  line: 198
  has: ) external whenNotPaused notBlacklisted(owner) notBlacklisted(spender) {
  says: permit is closed while the token is paused
  for:
  - evidence-2
  - what
- id: twa-paused
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v2/FiatTokenV2.sol
  line: 109
  has: ) external whenNotPaused notBlacklisted(from) notBlacklisted(to) {
  says: transferWithAuthorization is closed while the token is paused
  for:
  - evidence-2
  - what
- id: pause-mod
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/Pausable.sol
  lines:
  - 54
  - 55
  has: 'require(!paused, "Pausable: paused");'
  says: whenNotPaused reverts while paused is set
  for:
  - what
- id: unpause
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/Pausable.sol
  lines:
  - 78
  - 79
  has: function unpause() external onlyPauser {
  says: only the pauser can lift the pause
  for:
  - evidence-3
  - what
- id: update-pauser
  source: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  file: contracts/v1/Pausable.sol
  lines:
  - 86
  - 91
  has: function updatePauser(address _newPauser) external onlyOwner {
  says: the owner can name a new pauser
  for:
  - what
- id: paused
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: paused()(bool)
  is: 'true'
  says: the token is paused at the block
  for:
  - evidence-3
  - what
- id: pauser
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: pauser()(address)
  is: '0xc2ccd3e8b0daf733894c91c308c42fd8e09f9bb4'
  says: the pauser at the block
  for:
  - evidence-3
  - what
- id: pauser-code
  code: '0xc2ccd3e8b0daf733894c91c308c42fd8e09f9bb4'
  is: empty
  says: the pauser has no code
  for:
  - what
- id: pauser-nonce
  nonce: '0xc2ccd3e8b0daf733894c91c308c42fd8e09f9bb4'
  is: 2
  says: the pauser has sent two transactions
  for:
  - what
- id: owner
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: owner()(address)
  is: '0xd8885a2e222e6b03873776db36a075877056db4e'
  says: the token's owner at the block, not zero
  for:
  - what
- id: name
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: name()(string)
  is: EURK
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: totalSupply()(uint256)
  is: '1500000000000'
  says: '1,500,000 EURK (6 decimals) outstanding: the proxy is in use'
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: self-balance
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  is: '0'
  says: the proxy holds none of its own token
  for:
  - notes
- id: rescuer
  call: '0xfa99e789aa0164a7eac475f3eda666be1d0669f2'
  fn: rescuer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no rescuer is set
  for:
  - notes
- id: no-1271
  bytecode: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the implementation code
  for:
  - notes
- id: twa-sel
  selector: '0x08ed36720987c86a195f404f7073cb534a20a15d'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: transferWithAuthorization is in the implementation code
  for:
  - notes
- id: owner-eoa
  code: '0xd8885a2e222e6b03873776db36a075877056db4e'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: admin-eoa
  code: '0x1046726f5311e721e1d532c9a59d654b339433a2'
  is: empty
  says: the proxy admin has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0x1046726f5311e721e1d532c9a59d654b339433a2'
  is: 100
  says: the proxy admin has sent 100 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fa99e789, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EURK proxy (FiatTokenV3): permit and transfer authorizations accept only ECDSA, no ERC-1271; a holder
    whose account takes real code keeps direct approve and transfer. INFORMATIONAL PQ-19; dormant (paused; the live
    pauser key can unpause). Refuter agreed; after verification checks of the owner''s and proxy admin''s code and
    the admin''s nonce were added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/EIP-3009 require ecrecover == owner/from with no ERC-1271 (EIP2612.sol:80-85, EIP3009.sol:111-117); approve/transfer direct; all whenNotPaused, paused()=true, pauser EOA can unpause"
  claims: "7d7338de81d401df97f4597367fdf742bd3cfacfaadb2f0c73b38cb2a3e842ec"
related: []
---

## What happens

EURK lets a holder approve or pay by ECDSA signature, or call approve and transfer itself. Both are dormant while paused; its pauser, a key with no code, can unpause; the owner can name a new pauser. A holder whose account takes real code keeps only direct calls; EIP-7702 delegation keeps both.

## Evidence

- [permit and authorizations](https://etherscan.io/address/0x08ed36720987c86a195f404f7073cb534a20a15d#code) require the ECDSA-recovered signer to equal the owner or payer, with no ERC-1271 path.
- [approve and transfer](https://etherscan.io/address/0x08ed36720987c86a195f404f7073cb534a20a15d#code) act for the caller with no signature, under the same pause check as the signed paths.
- [paused](https://etherscan.io/address/0xfa99e789aa0164a7eac475f3eda666be1d0669f2#readProxyContract) returns true; only the pauser can unpause.

## Reviewer notes

### Mechanism

The proxy keeps its implementation in the ZeppelinOS slot (0x7050c9e0...), which holds FiatTokenV3 0x08ed...a15d, a Circle FiatToken derivative. permit (FiatTokenV2 lines 190-200, EIP2612 lines 61-86) requires EIP712.recover(...) == owner, then sets the allowance. transferWithAuthorization and receiveWithAuthorization (EIP3009 lines 89-164) require the recovered signer to equal from, then move its tokens; cancelAuthorization (lines 174-195) requires the authorizer. All go through ECRecover.recover, which calls ecrecover with all gas and reverts on a zero result (lines 70-71). Under EIP-8151 the recovery returns nothing for a holder whose account has real code; an EIP-7702 delegation still recovers. approve (FiatTokenV1 lines 208-218) and transfer (lines 272-282) act for msg.sender with no signature. Every one of these carries whenNotPaused (Pausable lines 54-57), and paused() is true at the block, so all are dormant. unpause (lines 78-81) is onlyPauser; the pauser 0xc2cc...9bb4 has no code and nonce 2. updatePauser (lines 86-93) is onlyOwner; owner 0xd888...db4e has no code. The proxy admin 0x1046...33a2 (no code, nonce 100) can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a holder with code: the signed functions call only ECRecover.recover; neither 0x1626ba7e nor 0x20c13b0b is in the implementation code.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas; the dossier lists no replays for this code.
- Ruled out: a signature others rely on: a payer can void an authorization by cancelAuthorization or by moving its balance; a permit only sets an allowance.
- Ruled out: path closed for good: the pause has a live setter (unpause by the pauser, updatePauser by the owner), so the path is dormant, not closed.
- Ruled out: a pause closing only the signed paths: approve and transfer carry the same whenNotPaused modifier.
- Ruled out: unused implementation: this proxy is the address in use (1,500,000 EURK outstanding); the implementation is not filed.
- Ruled out: holdings: ETH balance 0 and own EURK balance 0 at the block; the explorer's token, NFT and ERC-1155 transfer lists for the address up to the block are empty (a lead only); rescueERC20 needs a rescuer, which is unset (owner can set one). Holdings play no part in this notice.
- Ruled out: use: the explorer's transaction list shows no permit or authorization call ever, and the last call in March 2024 (a lead only).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
