---
id: zerobtc-11dbf784-signed-shortcut-lost
format: 2
title: ZeroBTC vault shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11dbf784098e296471a08251178f757156651085'
  name: ZeroBTC
  code: verified
  code_url: https://etherscan.io/address/0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956#code
  proxy_of: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  copies: 2
  family: 66cc7dd0f0e28867a9675e4890ad5c93
  upgradeable: 'yes'
  admin: '0xff727bdfa7608d7fd12cd2cda1e7736acbfcdb7b'
value:
  usd: 264
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell ZBTC holders that permit stops once their accounts take real code, and to call approve directly instead.
evidence_level: source
checks:
- id: permit
  source: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  file: contracts/erc4626/token/ERC2612.sol
  line: 53
  has: _verifyPermitSignature(owner, _nonces[owner]++, deadline);
  says: permit checks the owner's signature before setting the allowance
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  file: contracts/erc4626/utils/SignatureVerification.sol
  line: 82
  has: eq(owner, mload(0)) // owner == recoveredAddress
  says: the address returned by the ecrecover precompile must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  file: contracts/erc4626/token/ERC20.sol
  line: 72
  has: _allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x11dbf784098e296471a08251178f757156651085'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve from any account succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-open
  call: '0x11dbf784098e296471a08251178f757156651085'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x815e1d64'
  says: 'permit is open at the block: a bad signature reaches the check and reverts with InvalidSigner'
  for:
  - notes
- id: sel-permit
  selector: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has permit
  for:
  - notes
- id: sel-approve
  selector: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  fn: approve(address,uint256)
  says: the implementation code has approve
  for:
  - notes
- id: asset
  call: '0x11dbf784098e296471a08251178f757156651085'
  fn: asset()(address)
  is: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  says: the vault's asset is renBTC
  for:
  - what
- id: supply
  call: '0x11dbf784098e296471a08251178f757156651085'
  fn: totalSupply()(uint256)
  is: 198600
  says: ZBTC shares are in circulation at the block
  for:
  - what
- id: renbtc
  call: '0xeb4c2781e4eba804ce9a9803c67d0893436bb27d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11dbf784098e296471a08251178f757156651085'
  is: 69249
  says: the vault holds renBTC at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11dbf784098e296471a08251178f757156651085'
  is: 146057532219471683
  says: the vault holds 0.146 ETH
  for:
  - whose
- id: reserve
  source: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  file: contracts/erc4626/vault/ZeroBTCLoans.sol
  line: 533
  has: // Reduce the profit that will be split between the vault's LPs and ZeroDAO
  says: the ETH gas reserve is funded from profit shared between the vault's depositors and ZeroDAO
  for:
  - whose
- id: team
  source: '0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956'
  file: contracts/erc4626/utils/SafeTransferLib.sol
  line: 5
  has: /// @author ZeroDAO
  says: the verified source names ZeroDAO as its author
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11dbf784, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts.project: the cited line (SafeTransferLib.sol 5, @author ZeroDAO) is a library''s author
    line, modified from Solmate, and does not name the team that runs this vault; cite the vault''s own ZeroBTCLoans.sol
    lines 559-560 (fee shares owed to ZeroDAO) or leave project empty (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ZeroBTC proxy (verified, in use: 198,600 ZBTC supply, holds renBTC and 0.146 ETH): permit checks
    the owner''s signature by ECDSA only, no ERC-1271; a direct approve sets the same allowance and is open. PQ-19,
    INFORMATIONAL. The refuter''s objection was accepted: project zerodao cited the @author line of a library adapted
    from Solmate, and the vault''s own lines name ZeroDAO only as a fee recipient, so project is left empty (#797).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ZeroBTC proxy (verified, in use: 198,600 ZBTC supply, holds renBTC and 0.146 ETH): permit checks the owner's signature by ECDSA only, no ERC-1271; a direct approve sets the same allowance and is op..."
  claims: "4dcbec20dd2bc2685ec64dd31df31527a9f77dd671ab8c520b91cae2a0844df7"
related: []
---

## What happens

ZeroBTC is a renBTC vault whose shares (ZBTC) offer permit: an approval signed with ECDSA that anyone can submit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to ZeroBTC. permit (ERC2612.sol, lines 41-62) checks only the deadline, then calls _verifyPermitSignature(owner, _nonces[owner]++, deadline) and sets _allowance[owner][spender]. _verifyPermitSignature (SignatureVerification.sol, lines 59-89) calls the ecrecover precompile with all remaining gas and requires owner != 0 and owner == the recovered address; there is no ERC-1271 branch. Under EIP-8151 the precompile returns nothing for an owner with real code, so the comparison fails and permit reverts with InvalidSigner. approve (ERC20.sol, lines 66-77) sets _allowance[msg.sender][spender] with no guard. Neither function is overridden further down (ERC4626, ZeroBTCBase, ZeroBTCCache, ZeroBTCConfig, ZeroBTCLoans, ZeroBTC define neither), and both selectors are in the implementation's code. At the block, ZBTC has 198,600 units in supply and the vault holds 69,249 units of renBTC, so the address is in use; permit with a bad signature reaches the signature check (reverts InvalidSigner) and approve from any address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path closed by a guard: permit has only its caller-chosen deadline and the per-owner nonce; no pause, flag or setter gates permit or approve, and a call with a far deadline reaches the signature check at the block.
- Ruled out: an ERC-1271 path for owners with code: _verifyPermitSignature has none (lines 59-89).
- Ruled out: a fixed gas amount: the precompile gets gas(), so the change breaks nothing with nobody migrating.
- Ruled out: an unused implementation: this address is the initialized proxy (supply 198,600, renBTC held); the dossier lists no other copy, and the implementation 0x5e2e7e0f1e3def5b39c022cf87e1ba14bef0f956 is used through it.
- Ruled out: an override of approve or permit in the vault contracts: none in the verified source; the selectors d505accf and 095ea7b3 are in the implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
