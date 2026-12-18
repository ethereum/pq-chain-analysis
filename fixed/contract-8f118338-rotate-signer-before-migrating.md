---
id: contract-8f118338-rotate-signer-before-migrating
format: 2
title: Signed deposits stop if the deposit signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner, an active account, can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc#code
  proxy_of: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  copies: 2
  family: eb9e779ce93a022161a3fff4b33342e5
  upgradeable: 'yes'
  admin: '0x050f11c22e323da6c06d832f5fade11f5813a59f'
value:
  usd: 205
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Have the owner set a new key with setDepositSigner before the deposit signer's account takes real code.
evidence_level: bytecode
checks:
- id: entry
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 63826889c01461041157
  says: the dispatcher sends selector 0x826889c0 to the signed deposit entry
  for:
  - what
- id: entrybody
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b610b4956
  says: the entry jumps to the signed deposit body at 0x0b49
  for:
  - what
- id: typehash
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 7fe9942629bb698a6128c01ee3a9c41054cd748d5b05babd743dc79d67282c370b
  says: the signed deposit hashes its arguments with this EIP-712 type hash
  for:
  - what
- id: ecdsa
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b6001600160a01b031614610cf257604051638baa579f
  says: the recovered address must equal the stored signer, else the call reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: slotbase
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 7f705914aff29ec028f3f79f8732e0a12bdaab86b756b9dbbad88f30194a9a4800
  says: the contract keeps its settings from this storage base; the signer is at base+4
  for:
  - evidence-1
  - what
- id: slot
  storage: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  slot: '0x705914aff29ec028f3f79f8732e0a12bdaab86b756b9dbbad88f30194a9a4804'
  is: '0x000000000000000000000000196b61a668fb867612d7735f15a554a3b0311e22'
  says: the stored deposit signer is 0x196b61a668fb867612d7735f15a554a3b0311e22
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x196b61a668fb867612d7735f15a554a3b0311e22'
  is: empty
  says: the signer account has no code
  for:
  - evidence-1
- id: signernonce
  nonce: '0x196b61a668fb867612d7735f15a554a3b0311e22'
  is: 131
  says: the signer account has sent 131 transactions
  for:
  - evidence-1
- id: member
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b6118fd611465565b6001600160a01b0382165f9081526002919091016020908152604080832033845290915290205460ff16610b46576040516301b57d4b60e61b
  says: the member test at 0x18f5 looks up the caller in the deposit-member mapping (base+2) and reverts with 0x6d5f52c0
    if absent
  for:
  - what
- id: directpath
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b826108af816118f5565b6108bb8585858561194456
  says: deposit() runs the member test at 0x18f5 and then the deposit routine at 0x1944
  for:
  - what
- id: signedpath
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 805460ff19166001179055610d848b8b8b8b61194456
  says: after the signature matches, the signed entry marks the hash used and jumps straight to the deposit routine
    at 0x1944, with no member test
  for:
  - what
- id: nonmember
  call: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  fn: isDepositMember(address,address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000000000000000dead'
  is: false
  says: 0x…dead is not a deposit member for this token
  for:
  - what
- id: directrevert
  call: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x3bc1f1ed000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x6d5f52c0'
  says: deposit() from the non-member 0x…dead stops at the member test
  for:
  - what
- id: signedrevert
  call: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x826889c0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the signed entry from the same non-member, signed by another key, stops at the signature check, not a member
    test
  for:
  - what
- id: setsel
  selector: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  fn: setDepositSigner(address)
  says: the code has setDepositSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setbody
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b60040180546001600160a01b0319166001600160a01b03928316179055
  says: setDepositSigner writes the new address to the signer slot base+4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 5b3361143c610eda565b6001600160a01b0316146109a35760405163118cdaa760e0
  says: setDepositSigner first requires the caller to be the owner, else it reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8f118338a1fa41e7fa86be19a4e8b99ed58a6ecc'
  fn: owner()(address)
  is: '0x050f11c22e323da6c06d832f5fade11f5813a59f'
  says: the owner is 0x050f11c22e323da6c06d832f5fade11f5813a59f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x050f11c22e323da6c06d832f5fade11f5813a59f'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x050f11c22e323da6c06d832f5fade11f5813a59f'
  is: 60
  says: the owner account has sent 60 transactions
  for:
  - evidence-2
  - justification
- id: no1271
  bytecode: '0xe18f60c83033e876d135bbd59c97b4bec84a901a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector does not appear in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f118338, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Non-member deposits need an ECDSA signature from the stored deposit signer (no code), which the
    owner (no code, 60 txs) can replace with setDepositSigner; members deposit directly. After the card check, the
    author added bytecode and call checks showing the signed entry skips the member test that deposit() applies.
    INFORMATIONAL PQ-17 migration notice; candidate because judged from bytecode; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: signed deposit needs ECDSA from stored signer 0x196b\u20261e22 (no code); non-members can't use deposit(); owner 0x050f\u202659f, codeless, can reset it via onlyOwner setDepositSigner"
  claims: "a9d2b038fe2613cc92038596041f0038b4eec65178c3a2938f80762411e8f4a3"
related: []
---

## What happens

Callers who are not deposit members can deposit here with an ECDSA signature from one stored signer key; members deposit directly. If that key's account takes real code, signed deposits fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xe18f60c83033e876d135bbd59c97b4bec84a901a#code) recovers the deposit signature with ECDSA and reverts unless it is the stored signer, which has no code.
- The [owner](https://etherscan.io/address/0x050f11c22e323da6c06d832f5fade11f5813a59f), an account without code that has sent 60 transactions, can replace the signer with setDepositSigner.

## Reviewer notes

### Mechanism

The proxy delegates to 0xe18f…901a. Selector 0x826889c0 (seven arguments ending in a deadline and a signature) enters at 0x0b49: it checks the token, the amount and the deadline, reads the signer at slot base+4 of the namespaced storage (base 0x705914af…4800) and reverts if it is unset, builds an EIP-712 hash with type hash 0xe9942629… over the arguments and msg.sender, recovers it with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas), reverts with InvalidSignature (0x8baa579f) unless the result equals the stored signer, marks the hash used (base+5) and runs the same deposit routine as deposit(), which pulls the token from the caller and mints the paired token. deposit() itself skips the signature but runs the member test at 0x18f5 (mapping at base+2) before the same routine; the test is referenced only from deposit(), and the signed entry jumps from the signature check straight to 0x1944. From the non-member 0x…dead, deposit() reverts with the member error 0x6d5f52c0 while the signed entry reverts with InvalidSignature. setDepositSigner (0x86c16446) is onlyOwner and writes base+4.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the signed deposit compares the recovered address only (0x0ccb), and the final ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS then STATICCALL to address 1).
- Ruled out: an unused implementation: this address is the proxy users call; its owner and signer are set in its own storage.
- Ruled out: an unset or migrated key: the signer 0x196b…1e22 has no code and has sent 131 transactions.
- Ruled out: a closed path: no pause function exists; the signer is set and the owner can change it; whether a token pair is registered at the block was not read.
- Ruled out: a break with nobody migrating: the dossier lists no replays and no recoveries by this address in its latest traced transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
