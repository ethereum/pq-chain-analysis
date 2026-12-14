---
id: nftcontract-f8c72628-rotate-signer-before-migrating
format: 2
title: MNTGE Pass mint stops if the voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signer taking real code breaks it (an EIP-7702 delegation still works); the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  name: NFTContract
  code: verified
  code_url: https://etherscan.io/address/0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 98
impact: liveness
action: Replace the stored signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  line: 106
  has: return keccak256(message).toEthSignedMessageHash().recover(signature) == account;
  says: the voucher is hashed and its signature recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, the call the change alters
  for:
  - justification
  - what
- id: match
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  line: 119
  has: require(_verify(encoded, token, signer), "invalid token");
  says: mint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: voucher
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  lines:
  - 113
  - 117
  has: require(wallet == msg.sender, "invalid wallet");
  says: the voucher names the caller and this contract
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  slot: '0x11'
  is: '0x00000000000000000000006e01ef3e54dfe123b168e12d7efd3df3ceee281b01'
  says: the stored signer is 0x6e01ef3e54dfe123b168e12d7efd3df3ceee281b and phase two is on
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x6e01ef3e54dfe123b168e12d7efd3df3ceee281b'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: open
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: state()(uint8)
  is: 1
  says: 'the state guard passes: the sale is open'
  for:
  - what
- id: price
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: mintPrice()(uint256)
  is: 500000000000000000
  says: 'the price guard: a caller must send 0.5 ETH'
  for:
  - what
- id: supply-cap
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: supply()(uint256)
  is: 1400
  says: the sale cap is 1,400
  for:
  - evidence-3
  - what
- id: minted
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: mintSupply()(uint256)
  is: 1400
  says: 1,400 tokens count against the cap
  for:
  - evidence-3
  - what
- id: mint-amount
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: mintAmount()(uint256)
  is: 1
  says: each mint takes one token
  for:
  - evidence-3
  - what
- id: cap-require
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  line: 123
  has: require(mintSupply() + mintAmount <= supply, "mint has reached max supply");
  says: mint reverts when the count plus one exceeds the cap
  for:
  - evidence-3
  - what
- id: cap-revert
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  data: '0x6bc63893000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a2bca9a261d046bf7e2e880e855eb7b22063aefecae34fdb3e32056358543aba49707b1b4b327ab565950612a7b2f91ba8a9ef03b2c86215151d40fa7a7595311c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000f8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: mint has reached max supply
  override:
    '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
  says: a valid voucher, price stubbed to zero, reverts at the cap
  for:
  - evidence-3
  - what
- id: cap-raised
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  data: '0x6bc63893000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a2bca9a261d046bf7e2e880e855eb7b22063aefecae34fdb3e32056358543aba49707b1b4b327ab565950612a7b2f91ba8a9ef03b2c86215151d40fa7a7595311c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000f8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  override:
    '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000000000000000000000000000000000000000000579'
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: 0x
  says: with the cap raised by one the same voucher mints, price stubbed and its delegation cleared
  for:
  - what
- id: set-supply
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  lines:
  - 66
  - 68
  has: function setSupply(uint256 _supply) external onlyOwner
  says: setSupply raises the cap and is onlyOwner
  for:
  - what
- id: set-treasury
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  lines:
  - 74
  - 76
  has: function setTreasuryMax(uint256 _supply) external onlyOwner
  says: setTreasuryMax raises the treasury share, which lowers the count against the cap, and is onlyOwner
  for:
  - what
- id: set-signer
  source: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  file: contracts/NFTContract.sol
  lines:
  - 46
  - 48
  has: function setSigner(address _signer) external onlyOwner
  says: setSigner replaces the stored signer and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  fn: owner()(address)
  is: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
  says: the owner that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
  is: empty
  says: the owner is a single account with no code, not a contract
  for:
  - notes
- id: owner-live
  nonce: '0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9'
  is: 81
  says: the owner's account has sent 81 transactions, so the key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: spec-7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns a recovered address that holds an EIP-7702 delegation
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8c72628, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTContract''s mint takes vouchers only from one stored signer, which setSigner (onlyOwner, owner
    a live EOA with nonce 81) replaces, so the key holder rotates before its account takes real code. Re-rated LOW
    to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: the cap is full (mintSupply 1,400 = supply)
    but setSupply and setTreasuryMax are onlyOwner and can reopen it; the owner''s unsigned adminMint is not the
    users'' paid path. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner (46-48) writes the slot-0x11 signer the voucher mint compares, owner live (nonce 81); cap full but setSupply/setTreasuryMax reopen it; no 1271; adminMint is onlyOwner"
  claims: "166bd0f020838c7121d2e1744cacd506d586c3061ad679e6d7c37e0de966be46"
related: []
---

## What happens

MNTGE Pass mints against a voucher from one stored signer key; the sale is sold out at the block. The owner can reopen it with setSupply or setTreasuryMax: the path is dormant, not closed. The owner must set a new signer before that key's account takes real code, or every voucher fails.

## Evidence

- [The mint](https://etherscan.io/address/0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28#code) recovers the voucher's signature and requires it to equal the stored signer.
- The stored signer has no code; the [owner](https://etherscan.io/address/0xf34f2dd6fa5f52ebd9bfa7e7fa57498ad9f209c9), a live account, can replace it with setSigner at any time.
- The cap is full: 1,400 count against a cap of 1,400, so a valid voucher [reverts there](https://etherscan.io/address/0xf8c72628bd822e54e1fb2bf0c3484c10d1963e28#code).

## Reviewer notes

### Mechanism

mint (contracts/NFTContract.sol, lines 109-131) takes a voucher: abi.encode(wallet, this address) plus a 65-byte signature. _verify (105-107) hashes it with the eth-signed prefix, calls ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol, line 157), and compares the result with the stored signer (119). setSigner (46-48) replaces that address and is onlyOwner. Under the change a recovered account whose raw code is neither empty nor a 7702 delegation returns empty output, so recover reverts and every mint fails until the owner sets a new signer. The other guards on the path: state must be open (111, it is), the voucher must name the caller and this contract (115-117), the caller must send mintPrice (121, 0.5 ETH), the count plus mintAmount must fit supply (123), and the caller must not have claimed (125). At the block 1,400 count against a cap of 1,400, so line 123 is where a valid voucher reverts; setSupply (66-68) and setTreasuryMax (74-76), both onlyOwner, reopen it, and with the cap raised by one the same voucher mints. The owner is an account with no code that has sent 81 transactions. adminMint (141-146) lets the owner mint without a voucher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not a proxy and not an implementation others run: the code runs at this address alone, and the address is in use (1,500 tokens exist, 98 calls in the 90 days to the block).
- Ruled out: no ERC-1271 fallback: the code holds no isValidSignature selector (0x1626ba7e absent), so a signer that is a contract is never asked.
- Ruled out: no fixed gas given to the precompile: the recovery is a Solidity call that forwards all gas, so there is no sender-gas-limit card here.
- Ruled out: the signer's account has no code and no delegation at the block, so the path works today; the study's table shows 1,418 recoveries of it up to block 16,192,951.
- Ruled out: the claimed guard (125) is per wallet and comes after the cap, so it cannot reopen the path; setSupply and setTreasuryMax are the reopening conditions.
- Ruled out: the owner can mint without a voucher through adminMint, which has no supply check, so the voucher path is not the only way the owner can mint; users have no such path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
