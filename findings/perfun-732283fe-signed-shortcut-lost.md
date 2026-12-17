---
id: perfun-732283fe-signed-shortcut-lost
format: 2
title: PERFUN owner's signed mint stops if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints need the owner's ECDSA key; the direct mintTo and mint calls still work if its account
  takes real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  name: PERFUN
  code: verified
  code_url: https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code
  copies: 1
  upgradeable: 'no'
  admin: '0x999e2d0a2d8d22177a1b43123ca4064d56503a7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the owner to mint with mintTo or mint directly, or call transferOwnership to keep signed mints working,
  before migrating.
evidence_level: source
checks:
- id: recover
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1713
  has: require(message.recover(sig) == owner(), "SIGNATURE NOT VALID");
  says: signatureChecker recovers the signer with ECDSA and requires it to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 241
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: mintwithsig
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 1717
  - 1723
  has: signatureChecker(message, sig);
  says: mintWithSig checks the signature and then mints an NFT to the caller
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: supply
  call: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  fn: totalSupply()(uint256)
  is: 300
  says: total supply is 300 at the block
  for:
  - evidence-3
  - what
- id: maxmint
  storage: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  slot: 10
  is: 300
  says: storage slot 10, maxMint, is 300 at the block
  for:
  - evidence-3
  - what
- id: capdecl
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1658
  has: uint256 private maxMint = 300;
  says: maxMint is declared as the mint cap with value 300
  for:
  - notes
- id: capped
  call: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  fn: mintWithSig(string,bytes)()
  args:
  - x
  - '0x00'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: MAX CAP OF PERFUN EXCEEDED
  says: mintWithSig reverts at the block with MAX CAP OF PERFUN EXCEEDED
  for:
  - evidence-3
  - what
- id: pubmint
  call: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  fn: mint()()
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: MAX CAP OF PERFUN EXCEEDED
  says: mint passes the public gate for any caller and reverts only on the cap
  for:
  - notes
- id: slot8
  storage: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  slot: 8
  is: '0x000000000000000000000001999e2d0a2d8d22177a1b43123ca4064d56503a7e'
  says: slot 8 holds the owner in its low 20 bytes and isPublicMint true in byte 20
  for:
  - notes
- id: capsetter
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 1680
  - 1682
  has: function setMaxMintLimit(uint256 newMaxQty) public onlyOwner
  says: setMaxMintLimit writes maxMint and is onlyOwner
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 373
  - 376
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 393
  - 396
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership, onlyOwner, replaces the owner
  for:
  - action
  - evidence-2
  - what
- id: newowner
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 402
  - 405
  has: _owner = newOwner;
  says: the new owner is written into the owner slot
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  fn: owner()(address)
  is: '0x999e2d0a2d8d22177a1b43123ca4064d56503a7e'
  says: the owner at the block is 0x999e2d0a2d8d22177a1b43123ca4064d56503a7e
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x999e2d0a2d8d22177a1b43123ca4064d56503a7e'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x999e2d0a2d8d22177a1b43123ca4064d56503a7e'
  is: 14
  says: the owner has sent 14 transactions, so its key is live
  for:
  - action
  - evidence-3
  - what
- id: no1271
  bytecode: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271legacy
  bytecode: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: noproxy
  storage: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: firstminter
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  lines:
  - 1662
  - 1665
  has: msg.sender == firstMinter
  says: firstMinter is compared with msg.sender, not with a recovered address
  for:
  - notes
- id: mintto-line
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1701
  has: function mintTo(address to, uint256 quantity) external onlyOwner callerIsUser
  says: the owner can mint a chosen quantity to any address directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto-body
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1704
  has: _mint(to, quantity);
  says: mintTo performs the same _mint as mintWithSig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintto1-line
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1707
  has: function mintTo(address to) external onlyOwner callerIsUser
  says: the owner can also mint one token to any address directly
  for:
  - notes
- id: mint-line
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1696
  has: function mint() external isOpenMintable callerIsUser
  says: mint is a direct public call with the same gates as mintWithSig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-body
  source: '0x732283fedc3d9ec0997e7a2ba8fb721cad507881'
  file: PERFUN.sol
  line: 1698
  has: _mint(msg.sender, 1);
  says: mint does the same one-token mint to the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-732283fe, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is wrong; the owner can mint the same NFTs directly with mintTo(to, quantity)
    (and anyone can call mint() for one), so choosing rule 3 makes this PQ-19 (signed-shortcut-lost), not rotate-signer-before-migrating.;
    title: ''must rotate its key'' overstates the fix; the owner can still mint directly with mintTo, so the title
    should say the owner''s signed mint stops if its account takes real code.; action: it tells the team to call
    transferOwnership as the fix, but mintTo (and mint for  (the card was edited after this answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): mintWithSig compares the ECDSA-recovered signer with owner()
    (PERFUN.sol 1713), while the same NFTs can be minted without a signature by the owner through mintTo (1701-1710,
    onlyOwner) and by anyone through mint (1696-1699); the owner''s signed shortcut stops if its account takes real
    code and the direct calls still work. Signed mint is not active at the block (totalSupply 300, maxMint 300);
    the owner 0x999e2d0a2d8d22177a1b43123ca4064d56503a7e (no code, nonce 14) can raise the cap with setMaxMintLimit
    or rotate with transferOwnership. Resolved the refuter''s objections: pattern changed to PQ-19 and issue to
    signed-shortcut-lost; the title no longer says the owner must rotate; the action names the direct mintTo and
    mint path and presents transferOwnership only as a way to keep signed mints; What happens and the justification
    now say the direct mint still works.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSig's signatureChecker requires ECDSA recovery == owner() (PERFUN.sol:1713) beside direct mintTo/mint (1701,1696); cap-reached state and reopenable setters read at the block."
  claims: "d9b601a5462fc29d7931afa98a76cce7ab558bd472e33d69516d1ec2de845aff"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSig's signatureChecker requires ECDSA recovery == owner() (PERFUN.sol:1713) beside direct mintTo/mint (1701,1696); cap-reached state and reopenable setters read at the block."
  claims: "d9b601a5462fc29d7931afa98a76cce7ab558bd472e33d69516d1ec2de845aff"
related: []
---

## What happens

PERFUN mints an NFT on its owner's ECDSA signature; if the owner's account takes real code, signed mints stop (EIP-7702 delegations work). Direct mintTo and mint calls still work; signed mint is not active at the block (cap 300 reached), and setMaxMintLimit or transferOwnership can reopen it.

## Evidence

- [mintWithSig](https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code) recovers the signer with ECDSA and requires it to equal owner().
- [mintTo](https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code) and [mint](https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code) mint without a signature; [transferOwnership](https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code) replaces the owner key and [setMaxMintLimit](https://etherscan.io/address/0x732283fedc3d9ec0997e7a2ba8fb721cad507881#code) raises the cap.
- At the block the 300-token cap is reached and signed mints revert; the owner is [0x999e…3a7e](https://etherscan.io/address/0x999e2d0a2d8d22177a1b43123ca4064d56503a7e), an account without code.

## Reviewer notes

### Mechanism

signatureChecker (PERFUN.sol lines 1712-1715) requires message.recover(sig) == owner(); recover is OpenZeppelin ECDSA, which calls ecrecover (line 241) and treats a zero result as invalid (lines 242-243). Both mintWithSig overloads (1717-1723, 1725-1732) call signatureChecker and then mint to msg.sender. owner() returns _owner (Ownable lines 366-368); transferOwnership (393-396, onlyOwner) calls _transferOwnership (402-405), which writes _owner. mintWithSig also carries isOpenMintable (1662-1665; isPublicMint is true in slot 8 at the block) and callerIsUser (1668-1671). Its body first requires totalSupply() + 1 <= maxMint (line 1718), so at the block it reverts with MAX CAP OF PERFUN EXCEEDED: totalSupply() is 300 and maxMint (slot 10) is 300. The owner raises the cap with setMaxMintLimit (1680-1682, onlyOwner). onlyOwner (373-376) requires owner() == msg.sender; owner is 0x999e2d0a2d8d22177a1b43123ca4064d56503a7e, an account with no code and nonce 14 at the block. No ERC-1271 selector is in the runtime code; the recovery is ECDSA only. Not a proxy; the EIP-1967 implementation slot is empty. The same NFTs can also be minted directly: mintTo (lines 1701-1710, onlyOwner) mints any quantity to a chosen address and mint (lines 1696-1699) mints one to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: neither isValidSignature selector is in the runtime code, and signatureChecker compares the ECDSA recovery with owner() only (lines 1712-1715).
- Ruled out: a signature another party already holds and the contract checks later: mintWithSig checks the signature in the same call that mints (lines 1717-1723); no stored signature is re-checked.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA (ecrecover, line 241) called from Solidity with all gas; the dossier lists no scan result or replay for this code.
- Ruled out: a closed path: mintWithSig reverts at the block on the cap (totalSupply 300, maxMint 300), but the owner, an account without code with nonce 14, can raise the cap with setMaxMintLimit (lines 1680-1682) and replace its key with transferOwnership (lines 393-396); dormant, not closed.
- Ruled out: the firstMinter gate: firstMinter is compared with msg.sender (line 1663), not with a recovered address; isPublicMint is true at the block (slot 8 byte 20 = 1), so the gate passes for any caller.
- Ruled out: other copies or proxies: the dossier lists no copy and the scaffold found no proxy; this address runs its own code alone.
- Ruled out: value at stake: the tool reads 0 ETH and 0 priced tokens; totalSupply is 300.
- Ruled out: the signed path is a shortcut: the owner mints directly with mintTo (lines 1701-1710, onlyOwner) and anyone can call mint() (lines 1696-1699) for one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
