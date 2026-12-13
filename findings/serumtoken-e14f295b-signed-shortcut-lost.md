---
id: serumtoken-e14f295b-signed-shortcut-lost
format: 2
title: SERUM holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  name: SerumToken
  code: verified
  code_url: https://etherscan.io/address/0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0#code
  proxy_of: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xced66c64d6932d5a5ef01bee20f5f39d3ac2fbe2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve before moving an account to real code; permits from an account with real code
  stop verifying.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-delegate-by-sig
  selector: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no signed vote-delegation entry point
  for:
  - notes
- id: no-eip3009
  selector: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the code has no signed transfer authorisation
  for:
  - notes
- id: no-eip3009-receive
  selector: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: receiveWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the code has no signed receive authorisation
  for:
  - notes
- id: permit-fn
  selector: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined in the code that runs
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library reads the ecrecover precompile
  for:
  - notes
- id: match
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  source: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  file: src/SerumToken.sol
  line: 70
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can replace the implementation
  for:
  - notes
- id: owner
  call: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  fn: owner()(address)
  is: '0xced66c64d6932d5a5ef01bee20f5f39d3ac2fbe2'
  says: the proxy's owner is this address at the block
  for:
  - notes
- id: impl-owner
  call: '0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own storage is empty, so it is not used alone
  for:
  - notes
- id: supply
  call: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has its whole supply at this address
  for:
  - evidence-3
- id: symbol
  call: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  fn: symbol()(string)
  is: SERUM
  says: the token's symbol is SERUM
  for:
  - what
- id: permit-live
  call: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  data: '0xd505accf0000000000000000000000003eb42171606f018948699f31c32c5b5b801ee32e000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b8d6c77ec3384265061e10b0e129d09c0690d5fb2805a318839716ee222c8df1920917167769eb2111492de12b3fecde62d97a0e145a7c223033c5eda997e38ff'
  from: '0x3eb42171606f018948699f31c32c5b5b801ee32e'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block
  for:
  - evidence-3
- id: approve-call
  call: '0xe14f295b1de052b8c6a6b2b77b497439527aef26'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x3eb42171606f018948699f31c32c5b5b801ee32e'
  is: true
  says: a fresh account's approve call returns true at the block
  for:
  - evidence-2
- id: eip-8151-spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e14f295b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SerumToken 0xe14f295b, an EIP-1967 proxy whose implementation 0x7f16e6f7 has verified source
    read at the block: a live token with the whole 1,000,000,000 SERUM supply minted to the owner Safe 0xced66c64.
    Its EIP-2612 permit recovers the holder with ECDSA and requires the recovered address to be the permit owner,
    with neither ERC-1271 selector in the code, so a holder whose account takes real code loses only the signed
    route while approve keeps the same act open; nothing is locked, so the study''s LOW becomes INFORMATIONAL (PQ-19,
    impact liveness). The permit path is live: a permit signed by a fresh code-less account returns 0x and its approve
    returns true at the block. No other signed path (delegateBySig, EIP-3009) exists, and the owner Safe can replace
    the implementation. One fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:64-65) requires the signer to equal the holder; approve (ERC20Upgradeable.sol:143-147) sets the caller's own allowance, and a permit is accepted at the block."
  claims: "32ba307f0200fe941356b23b53dc38e78fc9746fe8fa7d5096adad732b76855f"
related: []
---

## What happens

The SERUM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0xe14f295b1de052b8c6a6b2b77b497439527aef26#code) is in use: its supply is minted and a permit signed by a fresh account is accepted at the block.

## Reviewer notes

### Mechanism

This address is a proxy; it delegates to the implementation at 0x7f16e6f7089dd4805ccaf1ea2d858a4de9f1f6b0. ERC20PermitUpgradeable.permit (lines 47-70) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 64; the ecrecover precompile at ECDSA.sol line 148), reverts unless the signer is the owner named in the call (line 65) and then calls _approve (line 69). ERC20Upgradeable.approve (lines 143-147) calls the same _approve with msg.sender as the owner, so a holder sets the same allowance without a signature. Neither isValidSignature selector is in the running code, and nothing pauses or filters the permit path. The token's whole supply is minted at this proxy, and a permit signed by a fresh account is accepted at the block. The owner (0xced66c64d6932d5a5ef01bee20f5f39d3ac2fbe2) can replace the implementation (SerumToken line 70, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the running code, and permit has no branch that asks the holder's account.
- Ruled out: another signed path left out: the running code has no delegateBySig, transferWithAuthorization or receiveWithAuthorization selector, and the source recovers a signature only in permit.
- Ruled out: an address not in use: the whole supply is minted at this proxy, a permit signed by a fresh account is accepted at the block, and the implementation's own storage is empty (owner() there is the zero address), so the token runs through this proxy.
- Ruled out: an immutable permit path: the owner can replace the implementation, so the team could change the permit code; the notice still applies to a holder who moves before that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
