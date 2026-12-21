---
id: zebeccard-b4f6e946-rotate-signer-before-migrating
format: 2
title: ZebecCard's signed purchases stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can install a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  name: ZebecCard
  code: verified
  code_url: https://etherscan.io/address/0xaa0878e38caeafc390876479f5a14c4705c7a54a#code
  proxy_of: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
value:
  usd: 2373
  whose: users
  basis: held
activity: {}
impact: liveness
action: Install a fresh signer key with setAdmin before moving the current signer account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  line: 1406
  has: address recoveredSigner = digest.recover(signature);
  says: the signature check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  line: 1407
  has: return recoveredSigner == admin;
  says: the recovered address must equal the stored admin for the signature to count
  for:
  - evidence-1
  - what
- id: ecdsa-lib
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - notes
- id: v2buy
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 1418
  - 1449
  has: require(_verifySignature(digest, signature), "Invalid signature");
  says: buyCardDirectV2 requires the backend signature before the purchase proceeds
  for:
  - evidence-1
  - what
- id: v2black
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 1567
  - 1606
  has: require(_verifySignature(digest, signature), "Invalid signature");
  says: buyBlackCardDirect requires the backend signature before the purchase proceeds
  for:
  - evidence-1
  - what
- id: v2swapblack
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 1667
  - 1710
  has: require(_verifySignature(digest, signature), "Invalid signature");
  says: swapAndBuyBlackCard requires the backend signature before the swap and purchase proceed
  for:
  - evidence-1
  - what
- id: v2swap
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 1807
  - 1843
  has: require(_verifySignature(digest, signature), "Invalid signature");
  says: swapAndBuyV2 requires the backend signature before the swap and purchase proceed
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty output when the recovered account holds real code, and still recovers an EIP-7702
    delegation
  for:
  - justification
  - what
- id: admin
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: admin()(address)
  is: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
  says: the stored admin at the block is 0x5f95d415...2080
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: owner()(address)
  is: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
  says: the owner that can call setAdmin is the same address at the block
  for:
  - action
  - evidence-2
- id: key-code
  code: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
  is: empty
  says: the signer key is an EOA at the block, so its signatures still recover today
  for:
  - justification
- id: key-nonce
  nonce: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
  is: 4
  says: 'the signer key has sent 4 transactions: a live account, presumed able to act'
  for:
  - notes
- id: setadmin
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 508
  - 510
  has: admin = _admin;
  says: setAdmin, callable only by the owner, installs a new signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 565
  - 588
  has: token.safeTransfer(user, amount);
  says: withdraw returns a user's card balance with no signature involved
  for:
  - what
  - whose
- id: deposit
  source: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  file: contracts/ZebecCard.sol
  lines:
  - 543
  - 556
  has: cardBalances[msg.sender] = result;
  says: deposits credit the depositor's own card balance
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  is: '2373317170'
  says: the proxy holds 2,373.32 USDC at the block
  for:
  - whose
- id: config
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: cardConfig()(uint256,uint256,uint256,uint256,address,address,address,address,uint256,uint256,uint256)
  is:
  - 150
  - 500
  - 250
  - 1629
  - '0x1cac92a38f7efec90617c3d1bc8f738c29eb49b1'
  - '0xea19a923f103a7599c0af1a14ccfa26eb107f1e9'
  - '0x71d184bd15de33c8a17918d3eb2337db9bf337b4'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 10000000
  - 1500000000
  - 10000000000
  says: the purchase counter reads 1,629 at the block and USDC is the card token
  for:
  - evidence-3
- id: tx-use
  tx: '0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80'
  to: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  ok: true
  says: a real purchase through this proxy succeeded at block 26,435,614, before the pinned block
  for:
  - evidence-3
- id: rec-gas
  bytecode: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  has: 60015afa
  says: 'the recovery is a staticcall to the precompile with all forwarded gas: no fixed gas amount'
  for:
  - notes
- id: admin-today
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: admin()(address)
  is: '0x742aa05ad5c51434abe1e5e9f376286c2a863005'
  at: 26538999
  says: 'at a later read the admin key is a different address: it was rotated after the block'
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
- who: r-b4f6e946, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZebecCard (proxy 0xb4f6e946 of verified implementation 0xaa0878e3) compares each backend fee
    signature with a stored admin key in its four v2 purchase functions; if that key''s account takes real code
    the four functions revert until the owner installs a new key with setAdmin. At the block the admin and the owner
    were the same live EOA (0x5f95d415, nonce 4, no code), so the key holder itself must rotate before migrating.
    The signed path was open: a real buyCardDirectV2 purchase succeeded 11 hours before the block and the purchase
    counter read 1,629. Users'' USDC card balances (2,373.32 USDC held) are withdrawable without any signature,
    so the impact is liveness, not locked funds. No ERC-1271 path and no fixed gas; the sender-gas-limits card for
    this address stays a separate issue, named in ruled_out. After the block the proxy was upgraded and both keys
    changed; the same recover-and-compare lines stand in the new implementation. Migration notice, PQ-17, INFORMATIONAL
    down from the study''s LOW. Fix: setAdmin a fresh key before moving the signer''s account to code. Corrections:
    none; the refuter agreed on every part.'
- who: "reader-30"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified lines show the recover-and-admin compare in all four v2 purchases, setAdmin as the owner-only fix, and a live purchase whose recovery matches the stored key at the block."
  claims: "21f8d2c5ffca686d68357fe3f513f9a5419d4e116b546bc81cb8090f492a0c84"
related: []
---

## What happens

A backend key signs the fee for four v2 purchase functions; a signature must recover to the stored admin key. If that key's account takes real code, the four functions revert until the owner sets a new key; an EIP-7702 delegation keeps working. Users' deposits stay withdrawable without a signature.

## Evidence

- The [verified source](https://etherscan.io/address/0xaa0878e38caeafc390876479f5a14c4705c7a54a#code) recovers each backend signature and requires a match with the stored admin in four v2 purchase functions.
- The [owner](https://etherscan.io/address/0x5f95d41554edcaff8b3b952590ca4045750f2080), the same key at the block, can install a new signer with setAdmin.
- 1,629 purchases had gone through this contract by the block; [this one](https://etherscan.io/tx/0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80) used the signed v2 buy path.

## Reviewer notes

### Mechanism

admin (line 150) is a stored address; initialize and initializeV2 set it and setAdmin (lines 508-510, onlyOwner) replaces it. _verifySignature (lines 1402-1408) hashes the purchase's EIP-712 struct, recovers the signature with ECDSA.recover (ECDSA.sol line 142), a staticcall to the ecrecover precompile, and requires the recovered address to equal admin. Four v2 purchase functions gate on it: buyCardDirectV2 (line 1449), buyBlackCardDirect (1606), swapAndBuyBlackCard (1710) and swapAndBuyV2 (1843). Under EIP-8151, once the admin account holds real code (an EIP-7702 delegation still recovers), the precompile returns empty output, the library reverts and the purchase reverts before anything moves; the four functions stay down until the owner installs a fresh key. The owner is the same EOA as the admin at the block, so the holder can rotate before or after migrating. The older purchase paths (buyCard, buyCardDirect, swapAndBuy and their partner variants) read fees from stored tiers and never call _verifySignature, so they keep working. The USDC it holds (2,373.32) is users' card balances: depositUsdc credits cardBalances, withdraw pays them out with no signature, and purchase fees go straight from the buyer to the vaults. The purchase counter read 1,629 at the block; the cited transaction's input starts with the buyCardDirectV2 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: none in the verified source; the recovered address is only ever compared with the stored admin (lines 1402-1408).
- Ruled out: The key is not immutable: it is the stored admin, and setAdmin (lines 508-510) replaces it, so rotating before migrating is enough.
- Ruled out: The setter is callable: the owner at the block is the same live EOA as the signer key (4 transactions, no code).
- Ruled out: The signed path is open: a real purchase through this proxy succeeded 11 hours before the block; the counter read 1,629.
- Ruled out: The signer keeps no direct path that would make this a lost-shortcut notice: the backend key signs fee quotes and never calls the contract, so the stored-key comparison decides.
- Ruled out: Users' deposits are not hostage to the signature: withdraw (lines 565-588) pays card balances with no signature, so the impact is liveness.
- Ruled out: No fixed gas amount sits on this path: the recovery forwards all its gas; the sender-gas-limits card zebeccard-b4f6e946-sender-gas-limits covers the tight-sender-limit issue separately.
- Ruled out: After this block the proxy was upgraded and both keys were changed (the sender-gas-limits card's later reads record both); the same recover-and-compare lines stand in the new implementation, so the notice applies to the current key holder too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
