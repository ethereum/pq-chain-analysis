---
id: renaissance-ad0ce331-fixed-signer
format: 2
title: Renaissance whitelist mint stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  name: Renaissance
  code: verified
  code_url: https://etherscan.io/address/0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd6650c1813b96a2581b82882c38a4f4ebe81316a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code, or deploy a replacement before that key moves; an
  EIP-7702 delegation is fine.
evidence_level: source
checks:
- id: recover
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  lines:
  - 111
  - 116
  has: require(_signerAddress == keccak256(
  says: the whitelist mint compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library gets the address from the ecrecover precompile
  for:
  - evidence-1
  - what
- id: written
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  line: 33
  has: address private _signerAddress = 0xabcda23d3ce3404149B74E05029778D9346511DE;
  says: the signer is set once, where the contract is deployed
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: signer-storage
  storage: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  slot: 12
  is: '0x000000000000000000abcda23d3ce3404149b74e05029778d9346511de010000'
  says: at the block the stored signer is 0xabcda2…11de, with the whitelist and public switches off
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signer-code
  code: '0xabcda23d3ce3404149b74e05029778d9346511de'
  is: empty
  says: the signer is an account without code, so it signs today
  for:
  - action
  - justification
  - what
- id: guard-open
  call: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  fn: whitelistMintOpen()(bool)
  is: false
  says: the whitelist sale is shut at the block
  for:
  - evidence-2
  - what
- id: guard-line
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  line: 103
  has: if (!whitelistMintOpen) revert SalePhaseClosed();
  says: the whitelist mint reverts while that switch is off
  for:
  - what
- id: sale-minted
  storage: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  slot: 20
  is: 2968
  says: 2,968 tokens of the sale allocation are minted
  for:
  - evidence-2
  - what
- id: sale-supply
  storage: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  slot: 19
  is: 2968
  says: the sale allocation is 2,968 tokens
  for:
  - evidence-2
  - what
- id: sale-cap-line
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  line: 107
  has: if (saleMinted + amount > saleSupply) revert MaxMintExceeded();
  says: a mint past the sale allocation reverts
  for:
  - what
- id: supply
  call: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  fn: totalSupply()(uint256)
  is: 3431
  says: 3,431 tokens are minted at the block
  for:
  - what
- id: max
  call: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  fn: maxSupply()(uint256)
  is: 3450
  says: the total cap is 3,450 tokens
  for:
  - what
- id: burns
  storage: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  slot: 1
  is: 0
  says: no token is burned, so the minted count equals the supply
  for:
  - what
- id: supply-line
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  line: 105
  has: if (_totalMinted() + amount > maxSupply) revert MaxMintExceeded();
  says: a mint past the total cap reverts
  for:
  - what
- id: reopen-whitelist
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  lines:
  - 189
  - 191
  has: function toggleWhitelistSale () external onlyOwner {
  says: the owner can switch the whitelist sale back on
  for:
  - evidence-2
  - what
- id: reopen-supply
  source: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  file: contracts/ERC721/Renaissance.sol
  lines:
  - 204
  - 206
  has: function setWhitelistSupply(uint256 whitelistSupply) external onlyOwner {
  says: the owner can raise the sale allocation
  for:
  - evidence-2
  - what
- id: owner
  call: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  fn: owner()(address)
  is: '0xd6650c1813b96a2581b82882c38a4f4ebe81316a'
  says: the owner is 0xd665…316a
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xd6650c1813b96a2581b82882c38a4f4ebe81316a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xd6650c1813b96a2581b82882c38a4f4ebe81316a'
  says: the owner has sent 182 transactions, so it can act
  is: 182
  for:
  - evidence-2
  - what
- id: selector
  selector: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  fn: mintWhitelist(bytes,uint256)
  says: the deployed code has the whitelist mint function
  for:
  - what
- id: tx
  tx: '0xfb71fb7bfb85f8376d2960f06b4ae1e9c961912aa1950a4699ec7198f49db7bc'
  to: '0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe'
  ok: true
  says: a whitelist mint called this contract and succeeded
  for:
  - evidence-3
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7e31366ca323d2bde3285391f2df423571303d6255779695c602a1f3dff5b63e000000000000000000000000000000000000000000000000000000000000001b735b3942605ddc322da4820afb60f18e2a60c470adfbeac3f0b07aab7ac83eb770d5b15792a0dd230323f451b057d0006f95b4cec0c7bdfa8461cad4af1394bf1b'
  is: '0x000000000000000000000000abcda23d3ce3404149b74e05029778d9346511de'
  says: the signature in that transaction recovers to the stored signer
  for:
  - evidence-3
- id: "who-sends"
  source: "0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe"
  file: "contracts/ERC721/Renaissance.sol"
  line: 121
  has: "_mint(msg.sender, amount);"
  says: "mintWhitelist acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-ad0ce331, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Renaissance''s whitelist mint checks an ECDSA signature against a signer written only at deployment
    (no setter selector in 18,164 bytes, no proxy, no delegatecall), so the old root issue is wrong: fixed-signer,
    PQ-17, INFORMATIONAL (was LOW). The path is dormant, not closed: the whitelist sale is off and its 2,968-token
    allocation used up, but toggleWhitelistSale and setWhitelistSupply are onlyOwner and the owner is a live EOA
    (nonce 182), with 19 of 3,450 tokens left. Refuter agreed (non-blocking note on evidence-2''s link); no correction.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist compares ecrecover with a signer written only at deployment (no setter selector, no proxy, no delegatecall); sale off and allocation used up but owner-only reopeners, 19 of 3,450 left"
  claims: "4aa033929680a4f22e5a5aa765adc50e10846113703a7dd4c68e1cdf0b2329f3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allowlisted buyers bring the key's signature and lose the whitelist mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "48ce2abbb736e5ef751885ca684b550d09b0220432129cbd12b8400249dd094f"
related: []
---

## What happens

Renaissance's whitelist mint needs an ECDSA signature from a signer fixed at deployment. The whitelist sale is off and the 2,968-token allocation used up, but the owner can reopen both; 19 of 3,450 tokens remain. A signer with real code stops whitelist mints. Allowlisted buyers cannot make it vouch.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0xad0ce331f2cd0ffe5fd7606697b49286b4561bfe#code) recovers with ECDSA and compares the result with the signer set at deployment, never asking that account.
- [The owner](https://etherscan.io/address/0xd6650c1813b96a2581b82882c38a4f4ebe81316a) can reopen both: the sale switch is off and the 2,968-token allocation is used up.
- [This whitelist mint](https://etherscan.io/tx/0xfb71fb7bfb85f8376d2960f06b4ae1e9c961912aa1950a4699ec7198f49db7bc) called the contract and its signature recovers to the stored signer.

## Reviewer notes

### Mechanism

mintWhitelist (contracts/ERC721/Renaissance.sol, lines 102-123) passes its guards and then requires _signerAddress == keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", bytes32(uint256(uint160(msg.sender))))).recover(signature) (lines 111-116). ECDSA.recover (ECDSA.sol, line 90) calls ecrecover (line 157) and reverts when it returns address(0). _signerAddress is written once, at line 33, and read only at line 111: the whole verified source of this address mentions it nowhere else, there is no setter, this address is not a proxy, and no function delegates. Under EIP-8151 ecrecover returns nothing for an account with real code, so the require reverts; a 7702 delegation still recovers. At the block whitelistMintOpen is false and saleMinted equals saleSupply (2,968), so the signed path is dormant: toggleWhitelistSale (line 189) and setWhitelistSupply (line 204) are owner-only, the owner is an account without code with nonce 182, and _totalMinted is 3,431 of the 3,450 cap. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code, and no function that recovers tests the signer's code.
- Ruled out: a function that replaces the signer: in the whole verified source _signerAddress appears only where it is set (line 33) and where it is compared (line 111); this address is not a proxy and no function delegates.
- Ruled out: the path closed for good: the sale is shut and its 2,968-token allocation is used up, but toggleWhitelistSale (line 189) and setWhitelistSupply (line 204) are owner-only, the owner is an account without code with nonce 182, and 19 tokens remain under the 3,450 cap.
- Ruled out: the signer key unset or dead: it is set to 0xabcda23d3ce3404149b74e05029778d9346511de, an account without code, and a real whitelist mint recovers it; its nonce is 0 because it signs off chain, and a key that never sent a transaction is presumed live.
- Ruled out: a signature-free sale of the same tokens: mintPublic (line 127) needs no signature but is a separate sale at 0.079 ETH, shut too and opened only by the owner (line 194); it does not stand in for the whitelist authorisation.
- Ruled out: a signature another party acts on before it is checked: the whitelist signature is checked in the same call that uses it, and nothing else reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
