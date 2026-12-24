---
id: rwtransfer-137e2a21-fixed-signer
format: 2
title: Remarkable Women sale stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  name: RWtransfer
  code: verified
  code_url: https://etherscan.io/address/0x137e2a21b41f73e112321c0a13671f39569cf326#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: const
  source: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  file: RWtransfer.sol
  line: 21
  has: address public constant WHITELIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the whitelist signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  file: RWtransfer.sol
  line: 101
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: a purchase signature counts only when ecrecover returns the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  file: RWtransfer.sol
  lines:
  - 130
  - 137
  has: IERC721(rwAddress).safeTransferFrom(vaultAddress, msg.sender, i);
  says: after the whitelist check, the buyer receives NFTs from the vault
  for:
  - what
  - whose
- id: signer-eoa
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: approved
  call: '0x3e69baab7a742c83499661c5db92386b2424df11'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  - '0x137e2a21b41f73e112321c0a13671f39569cf326'
  is: 'true'
  says: the vault lets this contract move its NFTs
  for:
  - notes
- id: paused
  call: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  fn: salePaused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - what
- id: cur
  call: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  fn: currentId()(uint256)
  is: '2717'
  says: the next token sold would be 2717
  for:
  - what
- id: own2717
  call: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  fn: canMintToken(uint256)(bool)
  args:
  - '2717'
  is: 'false'
  says: token 2717 is no longer in the vault
  for:
  - what
- id: setters
  source: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  file: RWtransfer.sol
  lines:
  - 41
  - 71
  has: function setCurrentId(uint256 _id) onlyOwner external {
  says: the owner can unpause and move the sale's token range
  for:
  - what
- id: owner-eoa
  nonce: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  min: 872
  says: the owner is a used account (it is also the vault)
  for:
  - what
- id: owner-code
  code: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  is: empty
  says: the owner and vault account has no code at the block
  for:
  - what
- id: r-owner
  call: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  fn: owner()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the owner is the vault account
  for:
  - whose
- id: r-vault
  call: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  fn: vaultAddress()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the vault is the owner's account
  for:
  - whose
- id: who-sends
  source: '0x137e2a21b41f73e112321c0a13671f39569cf326'
  file: 'RWtransfer.sol'
  line: 130
  has: 'require(isWhitelisted(msg.sender, signature), "Address not whitelisted");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-137e2a21, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is wrong; the NFTs sold come from the owner''s own vault (vaultAddress equals owner()),
    so whose should be operator (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RWtransfer (Remarkable Women whitelist sale, verified): whitelist sales need a signature recovering
    to the constant WHITELIST_SIGNER (no setter, no ERC-1271); NFTs move from the owner''s vault. Re-rated MEDIUM
    -> INFORMATIONAL PQ-17 (migration notice: the signer must move its account to code). Dormant: the sale is paused
    and the next token has left the vault; the owner (the vault account, live) can reopen it. Reader correction
    from the refuter: whose is the operator (the NFTs sold are the owner''s vault stock; owner() and vaultAddress()
    checks added).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhitelisted (RWtransfer.sol:101) requires ecrecover == constant WHITELIST_SIGNER (line 21), no setter or proxy; paused, currentId 2717 out of vault, owner setters all re-read ok"
  claims: "635ab86832beb26eb0ad4e5053fc2bb69f2ff73935cb92c1b41be33b089f6f19"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "1de0b64fbb20275da3f73d5e519e75b5fba109bdff1c08b65f90881edf484689"
related: []
---

## What happens

Buyers take Remarkable Women NFTs from the team's vault only with a signature from a signer fixed in the code. If that signer's account takes real code, every signature fails. The sale is paused and its next token has left the vault; the owner can reopen it. Minters can't make the key vouch.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x137e2a21b41f73e112321c0a13671f39569cf326#code) requires the recovered address to equal the constant WHITELIST_SIGNER.

## Reviewer notes

### Mechanism

whitelistMintNFT (RWtransfer.sol 118-141) checks the pause flag and supply, then isWhitelisted(msg.sender, signature) (98-102), which ecrecovers an eth-signed hash of the buyer's address and compares it with the constant WHITELIST_SIGNER (line 21). On success it calls safeTransferFrom from vaultAddress to the buyer; the vault has approved this contract for all. No function sets the signer and the contract is not a proxy. At the block salePaused is true and currentId 2717 is no longer owned by the vault, so a purchase reverts today; the owner (an account with no code, nonce 872) can call toggleSalePause and setCurrentId/setMaxAvailableId to reopen it. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second purchase path: whitelistMintNFT is the only function that transfers NFTs (lines 118-141).
- Ruled out: an ERC-1271 path for a signer with code: isWhitelisted only compares the ecrecover result (lines 98-107).
- Ruled out: funds at risk in the contract: it holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
