---
id: contract-60b38f61-rotate-signer-before-migrating
format: 2
title: Minter Token mints stop if its signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  code: bytecode
  code_url: https://etherscan.io/address/0x60b38f61b51590b811bebe75a21b523767a50c36#code
  proxy_of: '0x362acf70409eb91f3f865e95542038c036beba2f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x19ba166b4137d5519d0554f95593a26363f4e98f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x362acf70409eb91f3f865e95542038c036beba2f'
  has: 60c960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166108ba8683611a3f90919063ffffffff16565b73ffffffffffffffffffffffffffffffffffffffff1614610910
  says: mint loads the signer from slot 0xc9, recovers the signature with ECDSA and continues only if the two addresses
    are equal
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x362acf70409eb91f3f865e95542038c036beba2f'
  has: 7f496e76616c69642048617368
  says: the code carries the revert text Invalid Hash used when the recovered address differs
  for:
  - evidence-1
  - what
- id: mintsel
  selector: '0x362acf70409eb91f3f865e95542038c036beba2f'
  fn: mint(bytes,address,uint256,string)
  says: the implementation dispatches mint(bytes,address,uint256,string)
  for:
  - what
- id: no1271
  selector: '0x362acf70409eb91f3f865e95542038c036beba2f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: setsel
  selector: '0x362acf70409eb91f3f865e95542038c036beba2f'
  fn: setSignerAddress(address)
  says: the implementation dispatches setSignerAddress(address)
  for:
  - action
  - evidence-2
- id: setter
  bytecode: '0x362acf70409eb91f3f865e95542038c036beba2f'
  has: 5b610541611861565b8060c960006101000a81548173ffffffffffffffffffffffffffffffffffffffff0219169083
  says: setSignerAddress runs the owner check and then writes the new key to slot 0xc9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  fn: signerAddress()(address)
  is: '0x704C72301006E177fffA092F9EbD75236506D729'
  says: the stored signer key at the block
  for:
  - evidence-1
  - what
- id: signer-nonce
  nonce: '0x704c72301006e177fffa092f9ebd75236506d729'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: signer-code
  code: '0x704c72301006e177fffa092f9ebd75236506d729'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  fn: owner()(address)
  is: '0x66c7A02E849B3871b878D7F0Ad8872ADBe045CA8'
  says: the owner that can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x66c7a02e849b3871b878d7f0ad8872adbe045ca8'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x66c7a02e849b3871b878d7f0ad8872adbe045ca8'
  fn: getOwners()(address[])
  is:
  - '0xc0e882ec2735ef6a793c74306371bdd92e187d7a'
  - '0x682641e00c0c78629bc395e2c7c40801b67df763'
  - '0xd6df698d967805b9f16ff0606a8c5593ec222b3d'
  - '0xe3b71b1464129a60036653b4bb2f9db062d01e44'
  says: the Safe has 4 owners
  for:
  - evidence-2
  - what
- id: safe-nonce
  call: '0x66c7a02e849b3871b878d7f0ad8872adbe045ca8'
  fn: nonce()(uint256)
  is: 165
  says: the owner Safe has executed 165 transactions, so it is live
  for:
  - evidence-2
- id: paused
  call: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: supply
  call: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  fn: totalSupply()(uint256)
  is: 1916
  says: 1,916 tokens at the block
  for:
  - what
- id: supply-before
  call: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  fn: totalSupply()(uint256)
  is: 1915
  at: 21999010
  says: 1,915 tokens one block before the last mint
  for:
  - what
- id: lastmint
  tx: '0xf4740c75234b7c900e9831b8ce9ffc42280d08a7ea71ccd98f25f659b3b8ac47'
  to: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  ok: true
  says: the transaction of block 21,999,011 that minted token 1,916 succeeded
  for:
  - evidence-3
  - what
- id: lastlog
  logs: '0x60b38f61b51590b811bebe75a21b523767a50c36'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 21998046
  to: 21999023
  count: 1
  has: 85aa4459165ecd6cf57a4df37032cb7507e84662
  says: 'one Transfer in that window: token 1,916 minted to the transaction''s sender'
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60b38f61b51590b811bebe75a21b523767a50c36'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-60b38f61, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SBT mint proxy: mint checks ECDSA against the signer in slot 0xc9, no ERC-1271; the owner, a
    live 2-of-4 Safe, can setSignerAddress first. Judged from bytecode. Key-rotation notice: INFORMATIONAL (PQ-17),
    from LOW. Refuter agreed. Candidate: whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2f019b60b641dae868acf72b82e1adf70f4160bbfd098c20dc2c1835abe2f586"
related: []
---

## What happens

Mint gives the caller a soul-bound token when the stored signer key signed for that caller with ECDSA. If that key's account moves to real code, mints fail until the owner, a 2-of-4 Safe, sets a new key; an EIP-7702 delegation still works. It is not paused; supply is 1,916 since block 21,999,011.

## Evidence

- The [implementation code](https://etherscan.io/address/0x362acf70409eb91f3f865e95542038c036beba2f#code) compares the recovered address with the stored signer and reverts with Invalid Hash otherwise.
- setSignerAddress, callable by the [owner Safe](https://etherscan.io/address/0x66c7a02e849b3871b878d7f0ad8872adbe045ca8), replaces the signer key.
- The [last mint](https://etherscan.io/tx/0xf4740c75234b7c900e9831b8ce9ffc42280d08a7ea71ccd98f25f659b3b8ac47) calls mint on this address and gives token 1,916 to its sender.

## Reviewer notes

### Mechanism

The proxy delegates to unverified implementation 0x362acf70. mint(bytes,address,uint256,string) (selector 0x216393c8) first checks the pause flag, then hashes abi.encodePacked(msg.sender, address(this), collection, tokenId, uri), wraps it in the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (a STATICCALL to the precompile with all gas) and requires it to equal the address in slot 0xc9 (signerAddress), else reverts 'Invalid Hash' (bytes from 0x86f). It then refuses this contract as collection, marks (collection, tokenId) as used, stores the uri and mints one token to msg.sender. setSignerAddress (0x046dc166, from 0x539) runs the onlyOwner check at 0x1861 and writes slot 0xc9. At block 26,438,999 the signer is 0x704c...d729, an account with no code and nonce 0; the owner and the proxy admin's owner are the Safe 0x66c7...5ca8 (version 1.3.0, threshold 2 of 4, nonce 165).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the implementation has no isValidSignature selector (0x1626ba7e) and the recovered address is only compared with slot 0xc9.
- Ruled out: A gas amount fixed in the code: the recovery forwards all remaining gas to the precompile (GAS before STATICCALL at 0x2631).
- Ruled out: A path closed for good: the contract is not paused and its owner Safe has sent 165 transactions; the signer key has never sent a transaction, so it is presumed live.
- Ruled out: A signature another party holds and relies on later: each signature is used once at mint by the caller it names; nothing pays out later on it.
- Ruled out: Another mint path: the internal mint is called from one place only (0xb39, inside mint); bf665f3d decodes (string,string,address) and runs the initializer, which also writes slot 0xc9.

### Questions

- Whose value is at stake: the contract holds no ETH, but it implements onERC721Received; does it hold NFTs or other tokens at the block, and does the soul-bound token carry value for its holders?
- Who holds the signer key 0x704c72301006e177fffa092f9ebd75236506d729 (the project's backend or another service)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
