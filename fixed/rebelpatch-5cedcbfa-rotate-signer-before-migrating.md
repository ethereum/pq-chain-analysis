---
id: rebelpatch-5cedcbfa-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Mint compares a recovered address with a stored signer; setSignerAddress carries the modifier onlyOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  name: RebelPatch
  code: verified
  code_url: https://etherscan.io/address/0x5cedcbfa5a4a21138ec955dd80f783a91bececa2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: mint-fn
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: function mint(bytes memory signature, string memory nonce, uint256 numberOfTokens)
  says: the whole mint function, from its header to its return
  lines:
  - 1969
  - 1989
  for:
  - evidence-1
- id: compare
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: require(messageHash.recover(signature) == _signerAddress, "Unrecognizable Hash");
  says: mint compares the recovered address with the stored signer address
  line: 1980
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: address private _signerAddress = 0xb403d77946B4Ac4FC7CA2EE1059e73f1b72D6e93;
  says: the stored signer address is declared with an initial value
  line: 1915
  for:
  - notes
- id: setter
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: function setSignerAddress(address addr) external onlyOwner {
  says: setSignerAddress is guarded by onlyOwner
  line: 1938
  for:
  - justification
  - what
- id: setter-body
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: _signerAddress = addr;
  says: the setter assigns the stored signer address
  line: 1939
  for:
  - notes
- id: guard
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares owner() with the caller
  line: 72
  for:
  - what
- id: paused-mod
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: 'require(!paused(), "Pausable: paused");'
  says: whenNotPaused requires paused() to read false
  line: 159
  for:
  - notes
- id: name-line
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: contract RebelPatch is ERC1155Compiler {
  says: the contract declaration
  line: 1907
  for:
  - name
- id: cap-line
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: uint public constant MAX_Tokens = 200;
  says: the mint cap constant
  line: 1914
  for:
  - notes
- id: cap-req
  source: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  file: RebelPatch.sol
  has: require( _mintedTokens.current() + 1 <= MAX_Tokens, "This exceeds the maximum number of NFTs on sale!");
  says: mint requires the mint count plus one to be at most the cap
  line: 1975
  for:
  - notes
- id: signer-slot
  storage: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  slot: '0xb'
  is: '0x000000000000000000000000b403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  says: the storage slot that holds the stored signer address reads this address
  for:
  - what
- id: signer-code
  code: '0xb403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  is: empty
  says: the stored signer address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xb403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  is: 6
  says: the stored signer address has sent 6 transactions
  for:
  - what
- id: owner
  call: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  fn: owner()(address)
  is: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
  says: owner() reads this address
  for:
  - what
- id: paused
  call: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: count
  call: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  fn: view_mint_count()(uint256)
  is: 0
  says: the mint count reads 0
  for:
  - what
- id: cap
  call: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  fn: MAX_Tokens()(uint256)
  is: 200
  says: the cap reads 200
  for:
  - what
- id: name
  call: '0x5cedcbfa5a4a21138ec955dd80f783a91bececa2'
  fn: name()(string)
  is: Rebel Patch
  says: name() reads Rebel Patch
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5cedcbfa, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint compares a recovered address with a stored signer; setSignerAddress
    carries the modifier onlyOwner. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint line 1980 compares the recovered address with _signerAddress; slot 0xb, empty code, nonce 6, onlyOwner setter, paused false, count 0, cap 200 are all read."
  claims: "b12fce128444d67e3d5690b9cd69a184dc971ed51c5b7720983673e166b3589f"
related: []
---

## What happens

Mint requires the recovered address to equal the stored signer address. That address has no code and has sent 6 transactions. setSignerAddress carries the modifier onlyOwner. paused() reads false; the mint count reads 0; the cap reads 200.

## Evidence

- [mint](https://etherscan.io/address/0x5cedcbfa5a4a21138ec955dd80f783a91bececa2#code) compares the recovered address with the stored signer address.

## Reviewer notes

### Mechanism

mint-fn is the whole signed function; compare is its comparison; setter and setter-body replace the stored signer; decl declares it; signer-slot reads it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: paused-mod and paused show the pause modifier and its read value; count, cap-req, cap and cap-line show the cap guard and its read values.

### Questions

- The mint function also requires checkBal(msg.sender) and msg.sender == tx.origin, which depend on the caller and a token balance; not read here.
- The owner() address has code that starts 0xef0100; how it reaches setSignerAddress is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
