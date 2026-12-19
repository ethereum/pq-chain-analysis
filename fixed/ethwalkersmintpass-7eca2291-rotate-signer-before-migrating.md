---
id: ethwalkersmintpass-7eca2291-rotate-signer-before-migrating
format: 2
title: ETH Walkers mint pass signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  name: ETHWalkersMintPass
  code: verified
  code_url: https://etherscan.io/address/0x7eca22913103e4a9d92b1ffd892b86d1906093e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSignerAddress before moving that signer account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: contracts/WalkerSeasonPass.sol
  line: 92
  has: address claimSigner = ECDSA.recover(digest, signature);
  says: the allowlist mint recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: contracts/WalkerSeasonPass.sol
  line: 93
  has: require(claimSigner == whitelistSigner, "Invalid Message Signer.");
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: contracts/WalkerSeasonPass.sol
  lines:
  - 62
  - 64
  has: function setSignerAddress(address signer) public onlyOwner { whitelistSigner = signer; }
  says: setSignerAddress is onlyOwner and replaces the stored whitelistSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: settimes
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: contracts/WalkerSeasonPass.sol
  lines:
  - 40
  - 45
  has: function setSaleTimes(uint[] memory _newTimes) external onlyOwner
  says: setSaleTimes is onlyOwner and resets the allowlist and public sale times
  for:
  - evidence-2
  - what
- id: signer
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: whitelistSigner()(address)
  is: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  says: the stored whitelistSigner is the owner account
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: owner()(address)
  is: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  says: the owner that can call setSignerAddress and setSaleTimes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  is: empty
  says: the owner and signer account has empty code at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  is: 86
  says: the owner and signer account has sent 86 transactions, so it is live
  for:
  - action
  - evidence-2
- id: endsale
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: endSale()(uint256)
  is: 1657054800
  says: endSale is the July 2022 end of the sale window
  for:
  - what
- id: dormant
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: allowlistETHWalkerMintPass(uint8,uint256,bytes)
  args:
  - 1
  - 0
  - 0x
  reverts_with: Allowlist-sale must be started
  says: the allowlist mint reverts at the block because the sale window has ended
  for:
  - evidence-3
  - what
- id: empty
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty ecrecover result becomes address(0) and ECDSA reports InvalidSignature
  for:
  - justification
  - what
- id: revert
  source: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with invalid signature on an empty recovery
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - notes
- id: paused
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: supply
  call: '0x7eca22913103e4a9d92b1ffd892b86d1906093e5'
  fn: totalSupply()(uint256)
  is: 64
  says: 64 mint passes exist at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty output for real code and still returns an EIP-7702 delegation
  for:
  - evidence-3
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
- who: r-7eca2291, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: EthWalkerSeasonPass 0x7eca22913103e4a9d92b1ffd892b86d1906093e5''s allowlist
    mint recovers with ECDSA and compares to the stored whitelistSigner (WalkerSeasonPass.sol 92-93); setSignerAddress
    and setSaleTimes are onlyOwner and the owner 0xf5616caba2d9f71c0fe46e6523470cc2f7506148 (no code, nonce 86)
    is also the whitelistSigner and can call them. The signed path is dormant at the block (the sale ended in July
    2022 and mint reverts ''Allowlist-sale must be started''); the owner can reopen it with setSaleTimes, and paused()
    is false. ECDSA.recover reverts on an empty recovery. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint recovers with ECDSA and compares to stored whitelistSigner (WalkerSeasonPass.sol:92-93); setSignerAddress/setSaleTimes are onlyOwner; owner=signer, path dormant."
  claims: "5f9db655914c0afb6c4fbd0ea1cc80f4ec90fb640e5a1d159d9217403a4fe37d"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint recovers with ECDSA and compares to stored whitelistSigner (WalkerSeasonPass.sol:92-93); setSignerAddress/setSaleTimes are onlyOwner; owner=signer, path dormant."
  claims: "5f9db655914c0afb6c4fbd0ea1cc80f4ec90fb640e5a1d159d9217403a4fe37d"
related: []
---

## What happens

The allowlist mint checks ECDSA signatures against whitelistSigner; the owner can replace it with setSignerAddress. Its 2022 sale ended and the mint is not active at the block; the owner can reopen it via setSaleTimes. If the signer takes real code, signatures fail; EIP-7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0x7eca22913103e4a9d92b1ffd892b86d1906093e5#code) recovers the signer with ECDSA and requires it to equal the stored whitelistSigner.
- The [owner](https://etherscan.io/address/0xf5616caba2d9f71c0fe46e6523470cc2f7506148) is also whitelistSigner and can replace the key with setSignerAddress and reopen the ended sale with setSaleTimes.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md), real code returns no recovered address; at the block the [allowlist mint](https://etherscan.io/address/0x7eca22913103e4a9d92b1ffd892b86d1906093e5#code) reverts with "Allowlist-sale must be started".

## Reviewer notes

### Mechanism

allowlistETHWalkerMintPass (contracts/WalkerSeasonPass.sol, lines 77-100) requires the sale window on line 78, builds an EIP-712 digest from index and sender, calls ECDSA.recover on line 92 and requires the recovered address to equal the stored whitelistSigner on line 93. setSignerAddress (onlyOwner, lines 62-64) writes whitelistSigner; setSaleTimes (onlyOwner, lines 40-45) writes allowListSale, publicSale and endSale. OpenZeppelin ECDSA.recover reverts with "ECDSA: invalid signature" when ecrecover returns address(0) (ECDSA.sol lines 171-174 and 26-27). Under EIP-8151 ecrecover returns empty output for an account with real code and still returns the address for an EIP-7702 delegation indicator, so a signer with real code makes the mint revert while a delegation still recovers. At block 26,438,999, owner and whitelistSigner are both 0xf5616caba2d9f71c0fe46e6523470cc2f7506148, an account with empty code and nonce 86; endSale is 1657054800 (2022-07-05), the allowlist mint reverts with "Allowlist-sale must be started" at the block, paused is false, and totalSupply is 64 of maxMintPass 500.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the allowlist mint compares only the ECDSA recovery with whitelistSigner (WalkerSeasonPass.sol line 93).
- Ruled out: a forged or empty signature passing: ECDSA.recover reverts with "ECDSA: invalid signature" when ecrecover returns address(0) (ECDSA.sol lines 171-174 and 26-27).
- Ruled out: the path closed for good: the sale window has ended at the block, but setSaleTimes is onlyOwner and paused is false, so the owner can reopen the signed path; it is dormant, not closed.
- Ruled out: another recovery site in the verified source: WalkerSeasonPass.sol line 92 is the only ECDSA.recover call; ERC721A and the OpenZeppelin helpers contain none.
- Ruled out: a proxy or implementation-only address: the address is not a proxy and runs its own verified code.
- Ruled out: a rated effect: the dossier lists no replay for this address and the code fixes no gas amount; the only effect is that a signer account with real code has its signatures refused.
- Ruled out: value at stake: the tool reads 0 ETH and 0 priced tokens at the block; totalSupply is 64 of 500, so holders of the 64 minted passes rely on the contract for their tokens, and any mint payment is forwarded to payoutsAddress.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
