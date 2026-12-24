---
id: rfg-1d674753-fixed-signer
format: 2
title: NFT presale stops if its fixed signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  name: RFG
  code: verified
  code_url: https://etherscan.io/address/0x1d674753a346e53f3c65b3d2087a81e319b5e83c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd4bc7e5a1bb316067e91255cbc7f9d915b72559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code, or open the public sale, which needs no signature,
  with setSaleIsActive.
evidence_level: source
checks:
- id: recover
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  line: 95
  has: return signerAddress == hash.recover(_signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  line: 35
  has: address private signerAddress = 0x38ED80ae81Ca5Ac262b909432FDE26Cd167ecAdE;
  says: the signer is set once, in the declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: req
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  line: 104
  has: require(matchAddresSigner(hash, _signature)
  says: presaleMint requires the signer check
  for:
  - evidence-2
  - what
- id: setters
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  lines:
  - 64
  - 83
  has: // Set Functions
  says: the owner's setters cover provenance, base URI, price and the sale flags, none the signer
  for:
  - justification
  - what
- id: slot
  storage: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  slot: '0x12'
  is: '0x00000000000000000000000038ed80ae81ca5ac262b909432fde26cd167ecade'
  says: the stored signer is the address written in the code
  for:
  - what
- id: sale
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  lines:
  - 77
  - 83
  has: function setSaleIsActive(bool _saleIsActive) public onlyOwner {
  says: the owner switches the public sale on or off
  for:
  - action
  - what
- id: mint
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  line: 123
  has: function mint(uint256 _mintAmount) public payable originGuard {
  says: the public mint takes no signature
  for:
  - action
  - justification
- id: withdraw
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: src/RFT/RFG.sol
  line: 195
  has: function withdraw() public onlyRole(CORE_ROLE) {
  says: mint revenue is paid out to the team's wallets
  for:
  - notes
- id: poff
  call: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  fn: presaleIsActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: soff
  call: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  fn: saleIsActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: owner
  call: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  fn: owner()(address)
  is: '0xfd4bc7e5a1bb316067e91255cbc7f9d915b72559'
  says: the owner who can switch the sales
  for:
  - what
- id: ononce
  nonce: '0xfd4bc7e5a1bb316067e91255cbc7f9d915b72559'
  min: 117
  says: the owner is an account that has sent transactions
  for:
  - what
- id: snonce
  nonce: '0x38ed80ae81ca5ac262b909432fde26cd167ecade'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: scode
  code: '0x38ed80ae81ca5ac262b909432fde26cd167ecade'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: ptx
  tx: '0x3254968b2b3744d49284d7d9c4aad0e4b347d14508f1c642f188706cadc1f48a'
  to: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  ok: true
  says: a presale mint call to this contract succeeded
  for:
  - evidence-2
- id: who-sends
  source: '0x1d674753a346e53f3c65b3d2087a81e319b5e83c'
  file: 'src/RFT/RFG.sol'
  line: 116
  has: '_safeMint(msg.sender, totalSupply + i + 1);'
  says: 'presaleMint gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1d674753, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NFT presale stops if its fixed signer moves its account to real code. RFG mints NFTs; its presale
    needs an ECDSA signature from one fixed key. The contract has no function to replace that key. If its account
    took real code, presale signatures would fail; an EIP-7702 delegation still works. Both sales are off now; the
    owner can switch them on. Keep the presale signer''s account free of real code, or open the public sale, which
    needs no signature, INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "a0f71ec84a14bf50f4c7ac625632463dc9407bd0fdf4d9cccca7160535b14eb1"
related: []
---

## What happens

RFG mints NFTs; its presale needs an ECDSA signature from one fixed key. The contract has no function to replace that key. If its account took real code, presale signatures would fail. Both sales are off now; the owner can switch them on. Minters can't make the key vouch.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x1d674753a346e53f3c65b3d2087a81e319b5e83c#code) compares the recovered address with a key set in the code.
- [A presale mint](https://etherscan.io/tx/0x3254968b2b3744d49284d7d9c4aad0e4b347d14508f1c642f188706cadc1f48a) went through this signature check.

## Reviewer notes

### Mechanism

presaleMint (RFG.sol 98-120) requires matchAddresSigner(hash, signature) (line 104), which returns signerAddress == hash.recover(_signature) (95), ECDSA only, no ERC-1271 branch. signerAddress is a private variable initialised in its declaration (35); the only references to it are lines 35 and 95, so no function sets it. It sits in storage slot 0x12 and holds that value at the block. The owner functions at 65-83 set provenance, base URI, price and the two sale flags; grantRole and revokeRole only manage CORE_ROLE, which gates withdraw. The public mint (123-137) needs no signature, only saleIsActive and an origin check. Presale and sale are both off at the block; the owner (an account with code empty and 117 transactions) can switch either on. The signer has no code and has sent no transaction. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: matchAddresSigner (lines 94-96) only recovers.
- Ruled out: a setter for the signer: signerAddress appears only at lines 35 and 95; grantRole/revokeRole in the old note manage CORE_ROLE, not the signer.
- Ruled out: key state: the signer has no code and nonce 0 at the block, so it is a plain account today.
- Ruled out: a direct path: the public mint (lines 123-137) needs no signature while saleIsActive is on; devMint (183-193) is owner-only.
- Ruled out: one copy only, not a proxy, not upgradeable; the 2026-09 call in the dossier went to another contract, not a use of this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
