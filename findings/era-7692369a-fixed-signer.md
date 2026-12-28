---
id: era-7692369a-fixed-signer
format: 2
title: ERA allowlist mints end for good if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  name: ERA
  code: verified
  code_url: https://etherscan.io/address/0x7692369a8e859c652b2556beb4c0df0aae2638fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
unfixed: third-party
action: 'Keep the allowlist signer key a plain account or EIP-7702 delegation: this contract cannot replace it.'
evidence_level: source
checks:
- id: recover
  source: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  file: contracts/ERA.sol
  lines:
  - 137
  - 146
  has: ) == $signerAddress,
  says: checkValidity recovers the signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  file: contracts/ERA.sol
  line: 59
  has: $signerAddress = signerAddress;
  says: the constructor writes the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  file: contracts/ERA.sol
  line: 76
  has: checkValidity(msg.sender, signature, maxMintCountForWallet);
  says: allowlistMint checks the buyer's signature before minting
  for:
  - justification
  - what
- id: active-src
  source: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  file: contracts/ERA.sol
  line: 64
  has: require(allowlistMintActive, "allowlist mint is not active");
  says: allowlistMint requires the flag
  for:
  - evidence-2
  - what
- id: setter-active
  source: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  file: contracts/ERA.sol
  line: 107
  has: function setallowlistMintActive(bool value) public onlyOwner
  says: the owner can switch the allowlist mint on
  for:
  - what
- id: active
  call: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  fn: allowlistMintActive()(bool)
  is: false
  says: allowlist minting is off at the block
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  slot: 19
  is: '0x000000000000000000000086a872197044fcd9a9185e1e5fef6e2cb8f5eaca00'
  says: slot 19 packs allowlistMintActive (false) and the signer 0x86a87219...
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca'
  is: empty
  says: the signer is an account without code at the block
  for:
  - action
  - what
- id: owner
  call: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  fn: owner()(address)
  is: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x92b1df9e40723ab7c9ba7d9585204f514b1e1598'
  min: 409
  says: the owner has sent transactions
  for:
  - notes
- id: minted
  storage: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000bb9'
  says: 'the next token id is 3,001: 3,000 minted'
  for:
  - what
- id: cap
  call: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  fn: maxSupply()(uint256)
  is: 6000
  says: the supply cap is 6,000
  for:
  - what
- id: noproxy
  storage: '0x7692369a8e859c652b2556beb4c0df0aae2638fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - justification
- id: "who-sends"
  source: "0x7692369a8e859c652b2556beb4c0df0aae2638fa"
  file: "contracts/ERA.sol"
  line: 77
  has: "_mint(msg.sender, quantity);"
  says: "allowlistMint acts for its sender: allowlisted buyers send it with the signature"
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
reviews:
- who: r76-7692369a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to fixed-signer (PQ-17): ERA allowlist mint trusts a constructor-set
    signer with no setter; setFilteredOperator and updateSignedMintValidationParams do not touch it. Path dormant
    (allowlistMintActive false, live owner can reopen). Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidity: ECDSA vs signer written only in constructor; state stated: allowlistMintActive false, owner can switch on, 3,000 of 6,000 minted"
  claims: "557bea68fe4bc78395ea6bb03f9537418df275d8cff121c4c9bf072ebd0a6742"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlisted buyers bring the key's signature and lose the allowlist mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "facad2168c7d07fd35edfa2f8973467ac4bef18ae0c788af6466f5f249890a1a"
related: []
---

## What happens

ERA's allowlist mint needs an ECDSA signature from one signer key set at deployment. It is off at the block, with 3,000 of 6,000 tokens minted; the owner can switch it on. If the signer's account takes real code, no allowlist signature counts again. Allowlisted buyers cannot make it vouch.

## Evidence

- [checkValidity](https://etherscan.io/address/0x7692369a8e859c652b2556beb4c0df0aae2638fa#code) requires the ECDSA signer to equal a stored key that only the constructor writes.
- [allowlistMint](https://etherscan.io/address/0x7692369a8e859c652b2556beb4c0df0aae2638fa#code) runs only while allowlistMintActive is true; it is false at the block.

## Reviewer notes

### Mechanism

allowlistMint (ERA.sol, lines 62-78) requires allowlistMintActive (line 64), checks the supply cap (lines 69-74), then calls checkValidity (line 76), which recovers an EIP-191 signature over (wallet, maxMintCountForWallet, "ERA") with OpenZeppelin ECDSA and requires it to equal $signerAddress (lines 137-146). $signerAddress is private and written only in the constructor (line 59); no function in ERA.sol or its SeaDrop bases writes it, and the contract is not a proxy. Storage slot 19 packs allowlistMintActive (false) and the signer 0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca, an account without code at the block. The owner, an account without code, can set allowlistMintActive with setallowlistMintActive (line 107), so the path is dormant, not closed: 3,000 of 6,000 tokens are minted (slot 0 holds the next id 3,001). The owner can also mint without a signature through mintOwner and airdrop (lines 82-97), which is the team's own path, not a buyer's. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: checkValidity has only ECDSA.recover (lines 137-146).
- Ruled out: a setter for the signer: the row named setFilteredOperator and updateSignedMintValidationParams; setFilteredOperator (lines 99-101) only edits filteredOperators, and updateSignedMintValidationParams configures signers kept in the external SeaDrop contract, which SeaDrop checks, not this contract. So the root issue is a fixed signer, not a rotatable one.
- Ruled out: an upgrade path: the address has no EIP-1967 implementation and the tool reads it as not upgradeable.
- Ruled out: a path closed for good: allowlistMintActive is false, but the owner (an account without code) can set it again and the supply cap is not reached.
- Ruled out: a direct path for buyers: mintOwner and airdrop are owner-only; mintPublic and signed mints go through SeaDrop, outside this contract's own check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
