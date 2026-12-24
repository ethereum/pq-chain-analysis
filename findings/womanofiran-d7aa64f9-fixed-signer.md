---
id: womanofiran-d7aa64f9-fixed-signer
format: 2
title: Womanofiran mints stop for good if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  name: Womanofiran
  code: verified
  code_url: https://etherscan.io/address/0xd7aa64f9a6657126e79a222bef61599731d650fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b8df2ed8cae231f0a51a6cce7c920d523f028ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a new collection with a new signer before it moves.
evidence_level: source
checks:
- id: recover
  source: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  file: Womanofiran.sol
  line: 85
  has: return ECDSA.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32"
  says: signatureSignerMint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  file: Womanofiran.sol
  lines:
  - 94
  - 95
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint requires the recovered address to equal SignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: constant
  source: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  file: Womanofiran.sol
  line: 23
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-sel
  selector: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  fn: mint(address,string[],uint256,uint8,bytes32,bytes32)
  says: the deployed code has the signed mint function
  for:
  - what
- id: no-1271
  bytecode: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  fn: getPause()(bool)
  is: false
  says: sales are not paused
  for:
  - what
- id: minted
  storage: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the token id counter is 4
  for:
  - what
- id: maxsupply
  storage: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  slot: 11
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: maxSupply is 1,000
  for:
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the fixed signer has no code
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the fixed signer has never sent a transaction
  for:
  - action
  - evidence-2
- id: who-sends
  source: '0xd7aa64f9a6657126e79a222bef61599731d650fc'
  file: 'Womanofiran.sol'
  line: 88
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
- who: r-d7aa64f9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Womanofiran NFT: the only mint needs an ECDSA signature from the signer 0x4aea..5775 written
    into the code (the launchpad key of Grumpy Robots and Holopopik), no ERC-1271 or setter. PQ-17 notice, INFORMATIONAL
    from MEDIUM: breaks only if that key moves to real code; open, 4 of 1,000 minted. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the only mint requires recovery to constant 0x4aea..5775; no ERC-1271 or setter; 4 of 1,000 minted"
  claims: "0a4d75d6e14f7c23f2bae3e236bb4e779ad510e095e52af52c1cd9006a389195"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "a4ac5ee1bd06202db135f706e32a8a38be84961786742062f31c0cdc8097b20d"
related: []
---

## What happens

Womanofiran sells NFTs only through mint, which needs an ECDSA signature from a signer fixed in the code. Sales are open: 4 of 1,000 tokens are minted and the sale is not paused. If the signer's account takes real code, every mint fails. Minters can't make the key vouch.

## Evidence

- [mint](https://etherscan.io/address/0xd7aa64f9a6657126e79a222bef61599731d650fc#code) requires the recovered address to equal a constant signer, and no function changes it.
- The signer is [0x4aea…5775](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775), an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

mint (Womanofiran.sol, lines 88-108) checks pause, price, supply and count, then calls signatureSignerMint (lines 84-86), which hashes (_to, first URI, timestamp, value, count) as an Ethereum signed message and recovers it with OpenZeppelin ECDSA.recover, which calls ecrecover and reverts on a zero result. Line 95 requires the result to equal SignerAddress, a constant on line 23. Proceeds are forwarded at mint time (lines 104-107), so the contract holds no ETH. Under EIP-8151 ecrecover returns nothing for a signer with real code, so every mint would revert. The owner's functions (revealCollection, setMaxSupply, setPause, burn) mint nothing and cannot change the signer; the contract is not upgradeable. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the runtime code.
- Ruled out: a direct path that mints without the signature: mint is the only function that calls _mintAnElement (line 101), and no owner function mints.
- Ruled out: a closed path: getPause() is false, 4 of 1,000 tokens are minted (storage slots 7 and 11), and the owner 0x1b8d…28ef has no code and has sent transactions.
- Ruled out: a pending signature another party relies on: a signature is valid only for 300 seconds (line 97) and is used in the same call, so nothing is rechecked later.
- Ruled out: who holds the signer key: the source names the fee recipient KoalaMintDevAddress, but nothing on chain shows who holds 0x4aea…5775, so the card names no holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
