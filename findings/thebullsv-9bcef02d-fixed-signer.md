---
id: thebullsv-9bcef02d-fixed-signer
format: 2
title: TheBullsv minting stops if its fixed mint signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  name: Thebullsv
  code: verified
  code_url: https://etherscan.io/address/0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02#code
  copies: 2
  family: a1847eb6600b2c535f9558cb59a8e8a2
  upgradeable: 'no'
  admin: '0x2eecdbb98d26217349e28638b02d6ca6186ea882'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code while minting should stay open; this contract cannot change
  its signer.
evidence_level: source
checks:
- id: recover
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: Thebullsv.sol
  line: 67
  has: return ECDSA.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encode(_to,
    _tokenURI, _timestamp)))), v, r, s);
  says: the mint signature is recovered with ECDSA over the recipient, the first token URI and a timestamp
  for:
  - what
- id: ecr
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - justification
  - what
- id: cmp
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: Thebullsv.sol
  line: 76
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint reverts unless the recovered address is SignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: Thebullsv.sol
  line: 22
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the signer is a constant compiled into the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: Thebullsv.sol
  lines:
  - 40
  - 51
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner {
  says: the owner's functions set the metadata and the supply cap, not the signer
  for:
  - action
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: minted
  storage: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the token counter is at 3
  for:
  - what
- id: cap
  storage: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  slot: 10
  is: '0x00000000000000000000000000000000000000000000000000000000000003e9'
  says: the supply cap is 1,001
  for:
  - what
- id: owner
  call: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  fn: owner()(address)
  is: '0x2eecdbb98d26217349e28638b02d6ca6186ea882'
  says: the owner is the creator address
  for:
  - what
- id: who-sends
  source: '0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02'
  file: 'Thebullsv.sol'
  line: 70
  has: 'function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {'
  says: 'mint does not test its sender: any account can send it with the signature'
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
- who: r-9bcef02d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheBullsv (verified): mint works only with a signature from the signer fixed in the code 0x4aea...5775
    (no code, nonce 0), no setter, no ERC-1271; 3 of 1,001 minted, open. Re-rated MEDIUM to INFORMATIONAL, PQ-17
    (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TheBullsv (verified): mint works only with a signature from the signer fixed in the code 0x4aea...5775 (no code, nonce 0), no setter, no ERC-1271; 3 of 1,001 minted, open. Re-rated MEDIUM to INFORM..."
  claims: "712f227b1364674883b0e23f63361750fd949f8578b74efe86988cdc07fb4025"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "bcfcb3e0d224341c36974be03e7a3c47d023357e662b47f435341c054097b63a"
related: []
---

## What happens

TheBullsv mints only when a signature recovered with ECDSA matches one signer address fixed in its code. If that signer's account takes real code, every mint fails and the owner cannot replace the signer. Three of 1,001 tokens are minted; the sale is open. Minters can't make the key vouch.

## Evidence

- [mint](https://repo.sourcify.dev/contracts/full_match/1/0x9bcef02df29582e48af7319c85ac8f9d3f2e6d02/) requires the recovered address to equal the constant SignerAddress, else "Not authorized to mint".

## Reviewer notes

### Mechanism

mint (Thebullsv.sol, lines 70-88) checks the price and the supply cap, recovers the signer of (to, first token URI, timestamp) with OpenZeppelin ECDSA.recover (line 67; ecrecover at ECDSA.sol line 171) and requires it to equal the constant SignerAddress 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 (lines 22, 76). The payment is forwarded at once to the KoalaMint dev address (5%) and the creator (lines 84-87), so the contract holds nothing. The owner can only reveal metadata and set the supply cap (lines 40-51); there is no setter for the signer and the contract is not a proxy. At the block the signer address has no code and has sent no transaction; 3 tokens are minted of a cap of 1,001 (storage slots 7 and 10); the owner is the creator 0x2eecdbb98d26217349e28638b02d6ca6186ea882. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: mint compares the ECDSA result only (lines 66-76).
- Ruled out: a direct mint by the owner or the signer without a signature: _mintAnElement is private and called only from mint (lines 80-82, 90).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with all gas forwarded (ECDSA.sol line 171).
- Ruled out: a closed path: the cap (1,001) is not reached (3 minted) and the owner can raise it with setMaxSupply.

### Questions

- Who holds the signer key 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 (the KoalaMint launchpad, as the source's KoalaMint fee address suggests, or the creator)? The address has never sent a transaction, so the chain does not say.
- When was the last mint (the last Transfer from the zero address of this contract)? If minting has been idle for years the card should say the signed path is dormant, though the cap is not reached and the signer could still sign.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
