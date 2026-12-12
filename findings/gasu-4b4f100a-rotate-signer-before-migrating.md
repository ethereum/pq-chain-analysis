---
id: gasu-4b4f100a-rotate-signer-before-migrating
format: 2
title: Gasu mint signers must rotate their key before moving the account to code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  name: Gasu
  code: bytecode
  code_url: https://etherscan.io/address/0x4b4f100a045e87b794889509905bfcd0d381674d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a fresh key with setVerifyAddress before moving this owner account to real code.
evidence_level: executed
checks:
- id: name
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: name()(string)
  is: Gasu
  says: the collection's on-chain name, which the header shows
  for:
  - name
- id: verifyaddr
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: verifyAddress()(address)
  is: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  says: the stored signer address the code compares recoveries with
  for:
  - what
- id: owner
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: owner()(address)
  is: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  says: the owner is the same address as the stored signer
  for:
  - action
  - justification
  - what
  - whose
- id: signer-eoa
  code: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  is: empty
  says: the signer's account is an ordinary key-held account at the block
  for:
  - what
- id: signer-live
  nonce: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  min: 1
  says: the signer's key has sent transactions, so it is live
  for:
  - notes
- id: sig-site
  bytecode: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code's one call that forwards all its gas to the signature precompile, at the mint's recovery
  for:
  - evidence-1
  - what
- id: no-erc1271
  bytecode: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is nowhere in the runtime code
  for:
  - what
- id: no-erc1271-alt
  bytecode: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  has: 0b135d3f
  absent: true
  says: nor the push4 encoding of that selector that recent compilers emit
  for:
  - notes
- id: no-erc1271-legacy
  bytecode: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: setter-writes
  bytecode: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  has: 600280546001600160a01b0319166001600160a01b0392909216919091179055
  says: setVerifyAddress writes the new address into the stored signer slot
  for:
  - notes
- id: exec-neg
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: mint(address,uint256,uint256,uint8,uint256,uint256)()
  args:
  - '0x1a642f0e3c3af545e7acbd38b07251b3990914f1'
  - 1
  - 1000000000000000
  - 28
  - '0x9aa58324b22edc0e167038df7ce5b7d7265959f9d805b7432b79435de814b9f5'
  - '0x20b52c97c2146d52eef1553bf59773e2c258a98ed93e6e50f111edac4255173e'
  from: '0x1a642f0e3c3af545e7acbd38b07251b3990914f1'
  reverts_with: invalid sign.
  says: 'a valid signature from another key is refused: the recovered address is compared with the stored one'
  for:
  - evidence-1
  - what
- id: exec-2022
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: mint(address,uint256,uint256,uint8,uint256,uint256)()
  args:
  - '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  - 1
  - 1000000000000000
  - 27
  - '0xdead54b29930089e79ad13b7090d42d2aa8b1089af42f6479b02bd7413c1f65f'
  - '0x4f21ff1857c30e270a07116c23864068d307184d3cab2e1a4a307c19032b8286'
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  reverts_with: has ended
  says: the stored signer's real 2022 signature still passes the signature check; the mint reverts on the closed
    sale window
  for:
  - evidence-2
  - justification
  - what
- id: exec-pos
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: mint(address,uint256,uint256,uint8,uint256,uint256)()
  args:
  - '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  - 1
  - 1000000000000000
  - 27
  - '0xdead54b29930089e79ad13b7090d42d2aa8b1089af42f6479b02bd7413c1f65f'
  - '0x4f21ff1857c30e270a07116c23864068d307184d3cab2e1a4a307c19032b8286'
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  override:
    '0x26ec6a1d4b5f6306b353f0bdae63fd01afa101a3':
      code: '0x600160005260206000f3'
  is: ''
  says: 'with the logic contract''s window check stubbed, the same call completes the mint: only the window stops
    it'
  for:
  - notes
- id: rotate-gate
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: setVerifyAddress(address)()
  args:
  - '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the stored signer
  for:
  - evidence-3
- id: rotate-owner
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: setVerifyAddress(address)()
  args:
  - '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  from: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  is: ''
  says: the owner can set the stored signer, so the key can be rotated
  for:
  - action
  - evidence-3
  - justification
  - what
- id: batch-gate
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: setCurrentBatch(uint256)()
  args:
  - 4
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  reverts_with: 'Ownable: caller is not the owner'
  says: the batch setter is owner-gated, so a new batch stays in the owner's hands
  for:
  - notes
- id: airdrop-gate
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: airdrop(address[],uint256)()
  args:
  - - '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  - 1
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  reverts_with: 'Ownable: caller is not the owner'
  says: the direct mint without a signature is owner-gated
  for:
  - what
- id: sweep-gate
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: withdrawETH(address,uint256)()
  args:
  - '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  - 1
  from: '0xcb528287336a5f597d80777b711aa8b5246adfc8'
  reverts_with: 'Ownable: caller is not the owner'
  says: the held ETH leaves only through the owner-gated withdrawal
  for:
  - whose
- id: sweep-owner
  call: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  fn: withdrawETH(address,uint256)()
  args:
  - '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  - 1
  from: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  is: ''
  says: the owner can move the held ETH out at will
  for:
  - whose
- id: tx-2022
  tx: '0x133f499f90f443f9a30a14d6ef66a0e7439bd29d5ef9a7960eba2c21359668b6'
  to: '0x4b4f100a045e87b794889509905bfcd0d381674d'
  ok: true
  says: a real October 2022 mint that the stored signer's signature authorized
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b4f100a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gasu NFT mint: mint takes only a signature from the stored verifyAddress, which the owner (the
    same account, a live EOA with 146 transactions) replaces with setVerifyAddress. INFORMATIONAL PQ-17 notice,
    not LOW: nothing breaks unless that account takes real code. The sale window is closed at the block (mints revert
    ''has ended'' even on the stored signer''s real 2022 signature) but the owner can open a new batch, so the path
    is dormant, not closed; the card says so. Executed checks show the 2022 signature still passes the signature
    check and a stranger''s valid signature reverts; the ERC-1271 selector is absent in all three encodings. Refuter
    agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: executed checks show the stored signer's real signature still passes the recovery and a stranger's does not, the owner and signer are one live key that setVerifyAddress can rotate, and the card states the closed window with the owner-gated batch setter that reopens it"
  claims: "3386076eb60cd5541a30461c3b12d4d08550a8c2fc90951595c5fd96a5624e4a"
related: []
---

## What happens

Users mint only against a signature from one stored address, which the owner replaces with setVerifyAddress. Owner and signer are one account; if it takes real code, mints stop until the key is replaced. The sale window is closed: mints revert even on the stored signer's real signature.

## Evidence

- The [code](https://etherscan.io/address/0x4b4f100a045e87b794889509905bfcd0d381674d#code) recovers each mint signature with the precompile and rejects any other signer.
- A [mint](https://etherscan.io/tx/0x133f499f90f443f9a30a14d6ef66a0e7439bd29d5ef9a7960eba2c21359668b6) of October 2022 succeeded on the stored signer's signature.
- The [owner](https://etherscan.io/address/0xc4d363ad775a6bb175af5660b46ef2e3601e73ef) can replace the key; any other caller is refused.

## Reviewer notes

### Mechanism

mint(address,uint256,uint256,uint8,uint256,uint256) begins with one signature check: it hashes the EIP-712 struct mint(address sender,uint256 mintCount,uint256 mintPrice) over the recipient, the count and the price, wraps it as keccak256(0x1901 ++ stored domain (slot 1) ++ struct hash) and recovers it with the signature precompile, the code's one precompile call. A recovery that returns nothing reverts INVALID_SIG; the recovered address, masked, is compared with slot 2 and a mismatch reverts invalid sign. Only then follow caller == tx.origin, caller == the recipient, the current batch (slot 12) being set, and a static call to the stored logic address 0x26ec6a1d4b5f6306b353f0bdae63fd01afa101a3, isLegal(uint256,uint256,address,uint256), which answered has ended for the stored signer's real 2022 signature at the block; with that call stubbed the same call completed the mint. setVerifyAddress(address) writes slot 2 behind the Ownable gate against slot 0; owner() is 0xc4d363ad775a6bb175af5660b46ef2e3601e73ef, the same address verifyAddress() returns, an ordinary key-held account with 146 outgoing transactions. setCurrentBatch(uint256), owner-gated, writes the batch and its start time (slot 13, which DOMAIN_VERSION also returns). airdrop mints without a signature but is owner-gated. withdrawETH and withdrawERC20, owner-gated, are how the 0.004 ETH of held value leaves; the signed path moves none of it. An EIP-7702 delegation still recovers here; only real account code stops it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the runtime code holds neither the final isValidSignature selector 1626ba7e, nor the push4 form 0b135d3f that recent compilers emit, nor the legacy 20c13b0b form.
- Ruled out: A second signature check: the code's one gas-forwarding precompile call is the mint's recovery; the only other static call goes to the stored logic address for its window and quantity checks.
- Ruled out: A mint without a signature: airdrop mints directly but reverts for any caller but the owner, so users have no direct mint.
- Ruled out: The key being dead or unset: verifyAddress returns the live owner, an ordinary key-held account with 146 outgoing transactions, and its real 2022 signature still passes the signature check.
- Ruled out: Held funds moving through the signed path: the 0.004 ETH of held value leaves only through the owner-gated withdrawals; the mint path moves none of it.
- Ruled out: A path closed for good: the batch setter is owner-gated and callable, so the signed path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
