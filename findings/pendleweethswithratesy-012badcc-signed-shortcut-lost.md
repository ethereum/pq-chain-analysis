---
id: pendleweethswithratesy-012badcc-signed-shortcut-lost
format: 2
title: SY-weETHs holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops, and only for a holder that takes real code; approve still works,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  name: PendleWEEthsWithRateSY
  code: verified
  code_url: https://etherscan.io/address/0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d#code
  proxy_of: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  copies: 2
  family: efb38d2716a553e5ecfadcfba086c0e1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Tell share holders to call approve directly, not permit, once their account takes real code.
evidence_level: source
checks:
- id: symbol
  call: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  fn: symbol()(string)
  is: SY-weETHs
  says: the token's on-chain symbol is SY-weETHs
  for:
  - what
- id: permit-selector
  selector: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the permit function
  for:
  - what
- id: permit-recover
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-open
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 36
  - 44
  has: ) public virtual override {
  says: permit carries no modifier, so no pause, owner or window gate stops it
  for:
  - what
- id: ecdsa-throws
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when the recovery gives no address back
  for:
  - what
- id: approve-selector
  selector: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - what
- id: approve
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code that runs holds no final ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: it holds no legacy isValidSignature selector either
  for:
  - notes
- id: mint-to
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the receiver the depositor names
  for:
  - whose
- id: burn-from
  source: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 80
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares
  for:
  - whose
- id: paused
  call: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  fn: totalSupply()(uint256)
  is: 10745159879188469772
  says: the token has a supply at the block, so holders exist
  for:
  - notes
- id: impl-slot
  storage: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d'
  says: the proxy's implementation slot names the code cited
  for:
  - notes
- id: proxy-fallback
  source: '0x012badcc6e824c2ea32bd5367ebda3be3402c9c5'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 84
  - 107
  has: super._fallback();
  says: every caller except the admin is delegated to the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-012badcc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-weETHs proxy 0x012badcc, implementation 0xaeb81650 read at the block (EIP-1967 slot
    names it, the fallback delegates every non-admin call). permit recovers with ECDSA and requires the signer to
    be the owner named in the call, then sets the allowance; approve sets the caller''s own allowance; no ERC-1271
    selector is in the code, and the permit path is live (no modifier, paused() false, shares outstanding). PQ-19
    migration notice, INFORMATIONAL rather than the study''s LOW: only the signed route stops, by the holder''s
    own move to real code, and approve keeps working. Refuter could not break it and agreed. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit recovers with ECDSA and requires the owner, approve sets the caller's own allowance, no ERC-1271 path exists, and the permit path is live (no modifier, not paused)."
  claims: "accb5f14b6746bdc255d60b5c4374a148388f7032cb5379f782d2ae53f9a4ce9"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit recovers with ECDSA and requires the owner, approve sets the caller's allowance, no ERC-1271 selector exists, and the token is not paused."
  claims: "accb5f14b6746bdc255d60b5c4374a148388f7032cb5379f782d2ae53f9a4ce9"
related: []
---

## What happens

SY-weETHs lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. The permit has no pause or owner gate, and the token is not paused: the signed path is live.

## Evidence

- [permit](https://etherscan.io/address/0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d#code) recovers the signer with ECDSA and requires it to be the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy that delegates every call from a non-admin to the implementation at 0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d, which runs PendleWEEthsWithRateSY. permit (PendleERC20PermitUpg.sol, lines 36-55) has no modifier: it checks the caller's deadline (line 45), builds the EIP-712 permit hash with the owner's nonce, recovers the signer with ECDSA.recover (line 51) and requires it to equal the owner (line 52) before it sets the allowance. The ECDSA library reverts with "ECDSA: invalid signature" when the recovery gives no address back, so an owner whose account has real code cannot use permit under EIP-8151; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance with no signature, and _approve (lines 272-278) has no pause hook, so the pause on transfers (SYBaseUpg.sol, line 178) gates neither path. Shares are minted to the deposit's receiver (SYBaseUpg.sol, line 60) and burned from the caller on redeem (line 80).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit has none (lines 36-55), and the implementation's runtime code holds neither isValidSignature selector (checks no-1271, no-1271-legacy).
- Ruled out: a dormant or closed path: permit carries no modifier (line 44) and its only checks are the caller's deadline and the signature; paused() is false at the block, and the owner's pause gates transfers only (SYBaseUpg.sol, line 178).
- Ruled out: a rated issue: the dossier lists no replay of a real transaction for this code, the recovery is Solidity's ecrecover builtin with all gas forwarded, and no other party holds a signature that this contract checks later; nothing fails with nobody migrating.
- Ruled out: an unused address: totalSupply() is 10.745 shares at the block and the token is not paused, so holders exist and can use both paths; one other address runs this code and is not described here.
- Ruled out: a fixed gas amount: the recovery is not a 3,000-gas staticcall to the precompile but the Solidity builtin, so there is no gas finding.
- Ruled out: wrong code: the proxy's EIP-1967 slot holds 0xaeb816509a1fcc8b6cfa74c8a69b01d956f8a02d and its fallback delegates there for every caller but the admin (check proxy-fallback), so the source cited is the code that runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
