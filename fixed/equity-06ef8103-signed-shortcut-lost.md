---
id: equity-06ef8103-signed-shortcut-lost
format: 2
title: nDEPS holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path, and approve and transfer
  still work for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06ef81036432f64f622f635248903adf59cc5497'
  name: Equity
  code: verified
  code_url: https://etherscan.io/address/0x06ef81036432f64f622f635248903adf59cc5497#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell nDEPS holders whose accounts will take real code to approve and transfer directly; permits and signed
  transfers stop.
evidence_level: source
checks:
- id: code
  code: '0x06ef81036432f64f622f635248903adf59cc5497'
  is: contract
  bytes: 12231
  says: the address runs 12,231 bytes of contract code
  for:
  - notes
- id: supply
  call: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: totalSupply()(uint256)
  is: '0'
  says: no nDEPS shares are in supply at the block
  for:
  - evidence-3
  - what
- id: deuro
  call: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: dEURO()(address)
  is: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  says: the DecentralizedEURO this share token belongs to
  for:
  - notes
- id: reserve-back
  call: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  fn: reserve()(address)
  is: '0x06ef81036432f64f622f635248903adf59cc5497'
  says: that DecentralizedEURO names this address as its reserve, so it is the share token in use
  for:
  - what
- id: deuro-supply
  call: '0x37688530bef38711d600ee5773c21cc27c49a2aa'
  fn: totalSupply()(uint256)
  is: '0'
  says: no dEURO is in supply at the block, so nobody holds dEURO to invest
  for:
  - what
- id: sel-paused
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: paused()(bool)
  absent: true
  says: the runtime code has no paused() selector
  for:
  - notes
- id: sel-owner
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: owner()(address)
  absent: true
  says: the runtime code has no owner() selector
  for:
  - notes
- id: sel-upgrade
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: sel-permit
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
- id: sel-twa
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has transferWithAuthorization
  for:
  - evidence-2
- id: sel-rwa
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has receiveWithAuthorization
  for:
  - notes
- id: sel-cancel
  selector: '0x06ef81036432f64f622f635248903adf59cc5497'
  fn: cancelAuthorization(address,bytes32,uint8,bytes32,bytes32)
  says: the deployed code has cancelAuthorization
  for:
  - notes
- id: no-1271
  bytecode: '0x06ef81036432f64f622f635248903adf59cc5497'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x06ef81036432f64f622f635248903adf59cc5497'
  has: 0b135d3f
  absent: true
  says: the code holds no ERC-1271 selector in the shifted form newer libraries compile
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x06ef81036432f64f622f635248903adf59cc5497'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: create
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/DecentralizedEURO.sol
  line: 71
  has: reserve = new Equity(this);
  says: the DecentralizedEURO constructor creates its Equity and keeps it as reserve
  for:
  - notes
- id: symbol
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/Equity.sol
  line: 99
  has: ERC20("Native Decentralized Euro Protocol Share", "nDEPS")
  says: the token's symbol is nDEPS
  for:
  - notes
- id: permit-decl
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 52
  has: bytes32 s ) public virtual {
  says: permit is public and has no caller restriction
  for:
  - what
- id: permit-recover
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - action
  - evidence-1
  - justification
- id: permit-apply
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance
  for:
  - evidence-1
- id: auth-decl
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/impl/ERC3009.sol
  lines:
  - 57
  - 67
  has: bytes32 s ) external {
  says: transferWithAuthorization is external and has no caller restriction
  for:
  - what
- id: auth-recover
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/impl/ERC3009.sol
  line: 164
  has: require(ECDSA.recover(hash, v, r, s) == from, _INVALID_SIGNATURE_ERROR);
  says: a signed transfer requires the recovered address to be the payer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-move
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/impl/ERC3009.sol
  line: 169
  has: _transfer(from, to, value);
  says: a valid authorization moves the payer's shares
  for:
  - evidence-2
- id: auth-window
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/impl/ERC3009.sol
  lines:
  - 156
  - 158
  has: require(!_authorizationStates[from][nonce], _AUTHORIZATION_USED_ERROR);
  says: a signed transfer's only guards are its own window and unused nonce
  for:
  - notes
- id: cancel-recover
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/impl/ERC3009.sol
  line: 138
  has: require(ECDSA.recover(hash, v, r, s) == authorizer, _INVALID_SIGNATURE_ERROR);
  says: cancelAuthorization takes only the authorizer's signature
  for:
  - notes
- id: ecdsa
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: ecdsa-zero
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - what
- id: transfer-direct
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 104
  - 106
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own shares with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-direct
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: update-votes
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/Equity.sol
  lines:
  - 117
  - 127
  has: super._update(from, to, value);
  says: a transfer only adjusts votes and then calls the ERC-20 update
  for:
  - notes
- id: invest
  source: '0x06ef81036432f64f622f635248903adf59cc5497'
  file: contracts/Equity.sol
  lines:
  - 329
  - 336
  has: _mint(investor, shares);
  says: shares are minted only to someone who invests dEURO, which is taken from the investor
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-06ef8103, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Equity (nDEPS) share token: permit and ERC-3009 signed transfers recover with ECDSA only, approve
    and transfer the twins. Dormant at the block: its supply and its dEURO''s supply are 0, and dEURO''s reserve()
    names this address. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and ERC-3009 recover with ECDSA and must equal the holder; approve and transfer direct; supplies 0 and reserve() read, so dormant as stated"
  claims: "ad400f513e8b2667885f57140bf78a38a5a284441b64e76c7f148096714e510b"
related: []
---

## What happens

nDEPS, a DecentralizedEURO share token, lets holders approve or move shares by an ECDSA signature. No shares and no dEURO are in supply, so this is dormant until someone invests dEURO. A holder with real code loses it; an EIP-7702 delegation keeps it, and approve and transfer still work.

## Evidence

- [permit](https://etherscan.io/address/0x06ef81036432f64f622f635248903adf59cc5497#code) recovers the signer with ECDSA and requires it to be the owner; a valid one sets the owner's own allowance.
- [transferWithAuthorization](https://etherscan.io/address/0x06ef81036432f64f622f635248903adf59cc5497#code) moves the payer's shares only when the recovered address is that payer.
- [approve and transfer](https://etherscan.io/address/0x06ef81036432f64f622f635248903adf59cc5497#code) act for the caller with no signature; no shares are in supply at the block.

## Reviewer notes

### Mechanism

Equity is a plain ERC-20 share token; its DecentralizedEURO at 0x3768…a2aa names it as reserve. It has no owner, pause or upgrade function. permit (ERC20Permit.sol 44-67) checks the deadline, spends the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it is the owner (61-63), then sets the owner's allowance (66). transferWithAuthorization and receiveWithAuthorization (ERC3009.sol 57-122) call _transferWithAuthorization (144-170): the signer's own window and unused nonce are the only guards (156-158), the recovered address must be the payer (164), and the payer's shares move (169). cancelAuthorization (132-142) takes only the authorizer's signature (138). ECDSA.recover calls ecrecover (ECDSA.sol 148) and a zero result reverts (149-150, 173), so an account with real code recovers nothing under EIP-8151 while an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. transfer (ERC20.sol 104-108) and approve (127-131) act for msg.sender; Equity's _update (117-127) only adjusts votes before super._update. State at the block: totalSupply is 0 for nDEPS and for its dEURO, so the signed paths are dormant; shares appear only when someone invests dEURO (Equity.sol 329-336), which anyone may do once dEURO exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the signed functions compare only the ecrecover result (ERC20Permit 61-62, ERC3009 138 and 164) and no isValidSignature selector, plain or as compiled by newer libraries, is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas (ECDSA.sol 148).
- Ruled out: a signature another party holds and the contract rechecks later: each signed function acts in the same call (ERC20Permit 66, ERC3009 169).
- Ruled out: cancelAuthorization as a lost defensive act: it has no direct form, but an authorization signed by an account that later takes real code cannot run either (ERC3009 164).
- Ruled out: a guard that closes the path: no pause, owner or upgrade selector is in the code, and transfers only adjust votes (Equity.sol 117-127).
- Ruled out: a retired or implementation-only address: it is not a proxy and its DecentralizedEURO's reserve() is this address; it is an unused deployment with no shares or dEURO in supply, filed as dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
