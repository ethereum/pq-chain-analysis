---
id: contract-d53988a4-rotate-signer-before-migrating
format: 2
title: RIGHT CLICK SAVE ART mints stop if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Mints work until the signer's account takes real code; the owner can then set a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  code: bytecode
  code_url: https://etherscan.io/address/0xd53988a4814849dd7953b38191628e3f2ff2ab76#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
value:
  usd: 76
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new mint signer with setNewSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: name()(string)
  is: RIGHT CLICK SAVE ART
  says: the contract's name on chain
  for:
  - what
- id: mint-tx
  tx: '0x0859663fe425c02a7386bab0b7b118eb2f754b0e696d4365161799f3fd6195e3'
  to: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  ok: true
  says: the owner's 2022 mint of token 1965, paying 0.042 ETH
  for:
  - evidence-1
  - whose
- id: mint-ok
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  data: '0xc9bd2c51000000000000000000000000b0517ad37fb3c906bcba3dae29ebaa5471fcff6400000000000000000000000000000000000000000000000000000000000007ad000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029ce1ec232a12a93042f5132e96d61b1855fc8bb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ad6784a78eb672faa680f9c119686d52baa43c022b2a9dc51b27daa53dfd582a575ca4f0f1e7f65e1db3502783067ff17b6e6aed02e1beb21ffff37be19d89961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: WRONG PRICE
  says: the 2022 mint data passes the operating status and the signature check at the block and stops only at the
    price
  for:
  - evidence-1
  - justification
  - what
- id: mint-wrongid
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  data: '0xc9bd2c51000000000000000000000000b0517ad37fb3c906bcba3dae29ebaa5471fcff6400000000000000000000000000000000000000000000000000000000000007ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029ce1ec232a12a93042f5132e96d61b1855fc8bb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ad6784a78eb672faa680f9c119686d52baa43c022b2a9dc51b27daa53dfd582a575ca4f0f1e7f65e1db3502783067ff17b6e6aed02e1beb21ffff37be19d89961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: WRONG SIGNATURE
  says: 'the same signature for another token id is refused: the signature is checked against the stored signer'
  for:
  - evidence-1
  - justification
  - what
- id: mint-other-signer
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  data: '0xc9bd2c51000000000000000000000000b0517ad37fb3c906bcba3dae29ebaa5471fcff6400000000000000000000000000000000000000000000000000000000000007ad000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029ce1ec232a12a93042f5132e96d61b1855fc8bb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ad6784a78eb672faa680f9c119686d52baa43c022b2a9dc51b27daa53dfd582a575ca4f0f1e7f65e1db3502783067ff17b6e6aed02e1beb21ffff37be19d89961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xd53988a4814849dd7953b38191628e3f2ff2ab76':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: WRONG SIGNATURE
  says: 'with another address in slot 8 the same signature is refused: slot 8 is the signer the mint trusts'
  for:
  - what
- id: signer-slot
  storage: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  slot: 8
  is: '0x1125c046da14cfb87d803bb2b0dcf5c08e1622e9'
  says: the stored signer key at the block
  for:
  - action
  - what
- id: status-slot
  storage: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  slot: 6
  is: '0x101'
  says: byte 1 of slot 6, the operating status, is on
  for:
  - what
- id: status-gate
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  data: '0xc9bd2c51000000000000000000000000b0517ad37fb3c906bcba3dae29ebaa5471fcff6400000000000000000000000000000000000000000000000000000000000007ad000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029ce1ec232a12a93042f5132e96d61b1855fc8bb00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ad6784a78eb672faa680f9c119686d52baa43c022b2a9dc51b27daa53dfd582a575ca4f0f1e7f65e1db3502783067ff17b6e6aed02e1beb21ffff37be19d89961b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  override:
    '0xd53988a4814849dd7953b38191628e3f2ff2ab76':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: NOT OPERATIONAL
  says: with the operating status off, mint is refused
  for:
  - what
- id: status-owner
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: setOperatingStatus(bool)()
  args:
  - false
  from: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  is: []
  says: the owner can switch minting off
  for:
  - what
- id: rotate-owner
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: setNewSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  is: []
  says: the owner can set a new signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: setNewSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can set the signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: owner()(address)
  is: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-code
  code: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  is: 14
  says: the owner has sent 14 transactions
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  is: '42000000000000000'
  says: the contract holds 0.042 ETH
  for:
  - whose
- id: withdraw-owner
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: withdraw(address)()
  args:
  - '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  from: '0xb0517ad37fb3c906bcba3dae29ebaa5471fcff64'
  is: []
  says: the owner can withdraw the ETH
  for:
  - whose
- id: withdraw-other
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: withdraw(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: withdraw20-other
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: withdrawERC20(address,address)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdrawERC20 is owner only
  for:
  - notes
- id: own-token
  call: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  - 1965
  is: 0
  says: the contract does not hold its own minted token
  for:
  - notes
- id: no-1271
  bytecode: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 call
  for:
  - notes
- id: all-gas
  bytecode: '0xd53988a4814849dd7953b38191628e3f2ff2ab76'
  has: 60a0016020604051602081039080840390855afa
  says: the recovery staticcall forwards all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d53988a4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; minting live, the owner can setNewSigner
    or close it.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stored signer in slot 8 still verifies the 2022 mint (WRONG PRICE vs WRONG SIGNATURE), minting is on (slot 6), and only the EOA owner can rotate it via setNewSigner"
  claims: "274321de1d6f2467acbbfdbd025d8dd767101db894d0baff5f87b3c9cae0cc43"
related: []
---

## What happens

This NFT contract mints against an ECDSA signature of one stored signer key. Minting is open at this block; the owner can close it. If the signer's account takes real code, mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The one mint, in 2022](https://etherscan.io/tx/0x0859663fe425c02a7386bab0b7b118eb2f754b0e696d4365161799f3fd6195e3) still passes the signature check at this block; the same data for another token id fails with WRONG SIGNATURE.
- [setNewSigner](https://etherscan.io/address/0xd53988a4814849dd7953b38191628e3f2ff2ab76#code) replaces the signer key, and only the owner can call it; the owner is an account without code that has sent 14 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler, and confirmed with calls. mint and mintBatch first require byte 1 of slot 6 (operating status, else NOT OPERATIONAL), then a 65-byte signature, recover it with ECDSA (staticcall forwarding all gas) and require the result to equal the address in slot 8 (else WRONG SIGNATURE), then the price (0.042 ETH), the theme and that the id is not yet minted. setNewSigner (owner only) writes slot 8; setOperatingStatus (owner only) writes byte 1 of slot 6. Replaying the 2022 mint calldata at the block reverts with WRONG PRICE (with price overridden to 0: ALREADY MINTED), so the stored signer still verifies; with slot 8 or the status overridden it reverts with WRONG SIGNATURE or NOT OPERATIONAL. The signer key has nonce 0 and no code; who holds it is not shown.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 1626ba7e nor 20c13b0b appears in the bytecode, so a signer with real code is not asked another way.
- Ruled out: Fixed gas: the recovery staticcall takes GAS, all remaining gas, so EIP-8151's price rise alone breaks nothing.
- Ruled out: Proxy or copies: no proxy, not upgradeable, no other address runs this code.
- Ruled out: Holdings: 0.042 ETH (the owner's own 2022 mint payment); Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to it; its own token 1965 is held by the owner, not by it. withdraw and withdrawERC20 are owner only.

### Questions

- Who holds the signer key 0x1125c046da14cfb87d803bb2b0dcf5c08e1622e9 (nonce 0, no code at the block)? The owner can replace it either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
