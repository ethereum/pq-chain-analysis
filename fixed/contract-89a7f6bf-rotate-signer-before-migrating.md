---
id: contract-89a7f6bf-rotate-signer-before-migrating
format: 2
title: Catfish NFT minter stops free claims if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  code: bytecode
  code_url: https://etherscan.io/address/0x89a7f6bf7baabc39456856a2f563ebb5c8239c30#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51244f929a2ead334060fe4c58921285740e10bf'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signing key's account moves to real code.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 60006103ad828585610c8c565b9050600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461043f57
  says: the free claim recovers the signer of the struct hash and requires it to equal the address in storage slot
    5
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery is OpenZeppelin ECDSA (its upper bound on s)
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: claimed
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 436174666973684e46544d696e7465723a2061646472657373206861732061
  says: 'the claim reverts with ''CatfishNFTMinter: address has a(lready claimed)'', one free claim per address'
  for:
  - what
- id: uri
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 5b600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16630fcd7f8f
  says: after its signature check the second signed function calls updateTokenURI on the NFT in slot 4
  for:
  - what
- id: uri-sig
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 60006107d3828585610c8c565b9050600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the token-link update also requires the recovered address to equal the signer in slot 5
  for:
  - what
- id: signer
  storage: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  slot: '0x5'
  is: '0x00000000000000000000000017c2b5c3a343adc1414deefabcd696c4875e05c4'
  says: the stored signer is 0x17c2b5c3
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x17c2b5c3a343adc1414deefabcd696c4875e05c4'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: nft-mint
  call: '0x2c3d82cedb4bb99e7c304303c8267ad303df41f8'
  fn: mint(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  is: '57'
  says: the CatfishNFT contract still accepts a mint from this minter
  for:
  - what
- id: sim
  call: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  data: '0x00c76d68000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041274563fa1376344298d1a412b8a3e3fdb02fe3a5b501b9e36e56d33ac56bae310d7d881c41cb5213f86c8a32c360105d5287005eba8bffb5c703aaa5bcd5e57c1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: a claim signed by a test key succeeds when that key is the stored signer, so the signed path is open at
    the block
  for:
  - what
- id: setter
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 5b6106a9610cf8565b80600560006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner runs the owner check, then writes the new signer to slot 5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 5b610d00610f56565b73ffffffffffffffffffffffffffffffffffffffff16610d1e610a58565b73ffffffffffffffffffffffffffffffffffffffff1614610d7d57610d41610f56565b6040517f118cdaa7
  says: the owner check compares the caller with the owner and reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner
  call: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  fn: owner()(address)
  is: '0x51244f929a2ead334060fe4c58921285740e10bf'
  says: the owner is 0x51244f92
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x51244f929a2ead334060fe4c58921285740e10bf'
  is: 32
  says: the owner is an account that has sent 32 transactions
  for:
  - justification
  - what
- id: claim-tx
  tx: '0xf378c823813ee5a81d3c6918048b3e21a86b39f0384bf64e80eb750ad2a9aa3b'
  to: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  ok: true
  says: a signed free claim succeeded
  for:
  - evidence-2
- id: paid-tx
  tx: '0xbf6038486e5c7b2485b6c6d1da454eed44676c5d6524183be602652ef7b2d68a'
  to: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  ok: true
  says: a paid claimPayment mint succeeded
  for:
  - evidence-3
  - what
  - whose
- id: price
  call: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  fn: mintPrice()(uint256)
  is: '50000000000000000'
  says: the mint price is 0.05 ETH
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  is: '50000000000000000'
  says: the minter holds 0.05 ETH
  for:
  - evidence-3
  - whose
- id: withdraw
  bytecode: '0x89a7f6bf7baabc39456856a2f563ebb5c8239c30'
  has: 5b61059c610cf8565b600047
  says: withdraw runs the owner check, then reads the contract's whole balance to send out
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89a7f6bf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CatfishNFTMinter 0x89a7f6bf (unverified, read from bytecode): the free one-per-address claim and
    token-link updates require an ECDSA signature from the signer stored in slot 5 (no code, never sent a transaction),
    with no ERC-1271 path. INFORMATIONAL PQ-17 migration notice, a candidate on bytecode evidence. Path live: only
    one claim per address and a signer-set deadline guard it; a test claim succeeds at the block. Fix: the live
    owner 0x5124 can replace the signer with setSigner. Paid mints at 0.05 ETH and the NFT owner''s safeMint need
    no signature. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ECDSA recovery with signer slot 5 (no 1271); live path shown by signer EOA, NFT mint call and simulated claim; owner-only setSigner allows rotation"
  claims: "d0d8ff0288e1fb81f718b77a64bb7526f193306bf6ff93cbedd9ad0f9d11d651"
related: []
---

## What happens

This minter gives each address one free CatfishNFT, and updates token links, when the stored signer key signs with ECDSA. The path is live: the signer is set, the NFT accepts its mints, and only the owner can replace the signer. If that account takes real code, signed claims fail; paid mints go on.

## Evidence

- The [bytecode](https://etherscan.io/address/0x89a7f6bf7baabc39456856a2f563ebb5c8239c30#code) compares the ECDSA-recovered address with the stored signer before it mints, and has no ERC-1271 call.
- [A free claim](https://etherscan.io/tx/0xf378c823813ee5a81d3c6918048b3e21a86b39f0384bf64e80eb750ad2a9aa3b) minted with the signer's signature; the owner can replace the signer with setSigner.
- [A buyer](https://etherscan.io/tx/0xbf6038486e5c7b2485b6c6d1da454eed44676c5d6524183be602652ef7b2d68a) minted by paying the 0.05 ETH price, with no signature; the minter holds that 0.05 ETH.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Selector 0x00c76d68(address to, uint256 deadline, bytes32, bytes sig): requires the per-address claimed flag unset (revert 'address has already claimed'), deadline >= timestamp, hashes an EIP-712 struct (domain CatfishNFTMinter, version 1), recovers it with OpenZeppelin ECDSA (s-bound constant present; ecrecover precompile with all gas), requires the result to equal storage slot 5, sets the flag and calls mint(to) on the NFT in slot 4. Selector 0x6ed660f6 does the same check with a per-address nonce and calls the NFT's updateTokenURI. setSigner (0x6c19e783) runs the Ownable owner check (error 0x118cdaa7) and writes slot 5. claimPayment (0xc7dea2f2) mints to the caller for msg.value >= mintPrice with no signature. withdraw (0x3ccfd60b) is owner-only and sends the balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a closed path: at the block the signer slot holds a key with no code, the NFT's mint called from this minter returns token 57, and a simulated claim with the signer slot replaced by a test key succeeds.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: tokens held: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to this address up to block 26,438,999 (a lead); it holds 0.05 ETH from the one paid mint.
- Ruled out: other paths to the same mint: claimPayment mints for the 0.05 ETH price with no signature, and the NFT's owner (0x51244f92, also this minter's owner) can mint with safeMint; neither gives the free claim or the token-link update.

### Questions

- Who holds the signer key 0x17c2b5c3a343adc1414deefabcd696c4875e05c4? It has never sent a transaction; the team's own signing service is likely but not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
