---
id: blockclock-495fb448-fixed-signer
format: 2
title: BlockClock gift claims stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, gift holders lose the free clock and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x495fb4483d1782e92df66685920b857d52db93e3'
  name: BlockClock
  code: verified
  code_url: https://etherscan.io/address/0x495fb4483d1782e92df66685920b857d52db93e3#code
  copies: 1
  admin: '0xc102f76973f4890cab1b5d1ed26f3623381983af'
value:
  usd: 67
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: 'Keep the owner''s signing account free of real code while gifts are wanted: no function can replace the
  gift signer.'
evidence_level: source
checks:
- id: gift
  source: '0x495fb4483d1782e92df66685920b857d52db93e3'
  file: contracts/BlockClock/BlockClock.sol
  lines:
  - 113
  - 124
  has: _useAllowance(msg.sender, nonce, signature);
  says: claimGift mints to the caller after checking the caller's signed allowance
  for:
  - evidence-1
  - what
- id: cap
  source: '0x495fb4483d1782e92df66685920b857d52db93e3'
  file: contracts/BlockClock/BlockClock.sol
  line: 119
  has: require(nextTokenId <= 1024, "BC:cG:500");
  says: gifts are open while the next token id is at most 1,024
  for:
  - evidence-3
- id: ecdsa
  source: '0x495fb4483d1782e92df66685920b857d52db93e3'
  file: contracts/Libraries/SignedAllowance.sol
  line: 64
  has: require(message.recover(signature) == allowancesSigner(), "!INVALID_SIGNATURE!");
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x495fb4483d1782e92df66685920b857d52db93e3'
  file: contracts/BlockClock/BlockClock.sol
  line: 97
  has: _setAllowancesSigner(msg.sender);
  says: the constructor sets the deployer as the signer, the only call of the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x495fb4483d1782e92df66685920b857d52db93e3'
  file: contracts/Libraries/SignedAllowance.sol
  lines:
  - 86
  - 88
  has: function _setAllowancesSigner(address newSigner) internal {
  says: the only writer of the signer is internal
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosel
  selector: '0x495fb4483d1782e92df66685920b857d52db93e3'
  fn: setAllowancesSigner(address)
  absent: true
  says: the runtime code has no external setter of that name
  for:
  - evidence-2
- id: signer
  call: '0x495fb4483d1782e92df66685920b857d52db93e3'
  fn: allowancesSigner()(address)
  is: '0xc102f76973f4890cab1b5d1ed26f3623381983af'
  says: the stored gift signer
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x495fb4483d1782e92df66685920b857d52db93e3'
  fn: owner()(address)
  is: '0xc102f76973f4890cab1b5d1ed26f3623381983af'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-1
  - what
- id: deleg
  code: '0xc102f76973f4890cab1b5d1ed26f3623381983af'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: live
  nonce: '0xc102f76973f4890cab1b5d1ed26f3623381983af'
  is: 213
  says: the signer account has sent transactions; it is live
  for:
  - notes
- id: supply
  call: '0x495fb4483d1782e92df66685920b857d52db93e3'
  fn: totalSupply()(uint256)
  is: 247
  says: 247 clocks exist, so the next token id is below the gift cap
  for:
  - evidence-3
- id: seller
  call: '0x495fb4483d1782e92df66685920b857d52db93e3'
  fn: sellerConfig()(uint256,uint256,uint256,uint248,bool,bool,bool)
  is:
  - 455
  - 0
  - 1
  - 0
  - false
  - true
  - true
  says: the owner's free quota is 0 and locked, so the owner cannot give free clocks another way
  for:
  - notes
- id: "who-sends"
  source: "0x495fb4483d1782e92df66685920b857d52db93e3"
  file: "contracts/BlockClock/BlockClock.sol"
  line: 121
  has: "_mint(msg.sender, nextTokenId);"
  says: "claimGift acts for its sender: gift holders send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x495fb4483d1782e92df66685920b857d52db93e3"
  file: "@openzeppelin/contracts/finance/PaymentSplitter.sol"
  line: 102
  has: "function release(address payable account) public virtual {"
  says: "the ETH held goes to the payment splitter's shares, the team's"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-495fb448, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BlockClock NFT: claimGift mints a free clock only on an ECDSA signature from one stored gift signer,
    no ERC-1271; only the constructor sets that signer, and no setter or proxy replaces it, so moved from rotate-signer-before-migrating
    to fixed-signer, INFORMATIONAL PQ-17 (was LOW). The signer is the owner, an account with an EIP-7702 delegation
    (still recovers); gifts are open (247 of 1,024 minted) and the owner''s free quota is 0 and locked, so no other
    free path. whose left empty (the 0.037 ETH held goes to payment-split payees, not affected). No corrections
    by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimGift requires ECDSA recover == _allowancesSigner (SignedAllowance.sol:64), set only by the constructor (BlockClock.sol:97); signer = owner, delegated, 247 minted, all checks ok"
  claims: "34fdbb1ada37ae1011d87920eee11d4399b42316fdb479dda6e1aab0c029c806"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claimGift is a free gift mint, the ETH goes to the team splitter, no deposit waits behind the signature; gift holders send, the owner's key signs: third-party holds."
  claims: "fdd55e89119af62d950ef65f73b4fea222b4a30d86a14f9fe77adfbc58de80d7"
related: []
---

## What happens

BlockClock mints a free clock to an account that shows a gift signed with ECDSA by one stored key, its owner's. Only the constructor sets that key. If its account takes real code, gift claims stop; an EIP-7702 delegation, which it holds, keeps working. Gift holders cannot make it vouch.

## Evidence

- [claimGift](https://etherscan.io/address/0x495fb4483d1782e92df66685920b857d52db93e3#code) mints only if the signature recovers to the stored signer, which is the owner.
- The [constructor](https://etherscan.io/address/0x495fb4483d1782e92df66685920b857d52db93e3#code) sets the signer; its setter is internal and called nowhere else.
- The [signer's account](https://etherscan.io/address/0xc102f76973f4890cab1b5d1ed26f3623381983af) holds an EIP-7702 delegation; 247 clocks exist, below the gift cap of 1,024.

## Reviewer notes

### Mechanism

claimGift(offset, onHex, nonce, signature) requires nextTokenId <= 1024, then _useAllowance(msg.sender, nonce, signature): validateSignature hashes (account, nonce, this contract) as an eth-signed message, recovers it with OpenZeppelin ECDSA and requires the result to equal _allowancesSigner, then marks the message used. _allowancesSigner is written only by the internal _setAllowancesSigner, which only the constructor calls (with the deployer). There is no proxy and no external setter, so the key cannot be replaced. At the block the signer and the owner are the same account, 0xc102...83af, which holds an EIP-7702 delegation to 0x63c0...e32b and has nonce 213; totalSupply is 247, so the gift path is open. claimGift has no pause guard. Under EIP-8151 a delegation still recovers; if that account takes real code, recover returns an address that never matches and every gift claim reverts. Nothing is locked: gifts are free mints. Amended text: gift holders need the key's signature and lose the free clock when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validateSignature only compares the ECDSA result with the stored signer (SignedAllowance line 64).
- Ruled out: the old note's setters (setAuctionConfig, setSellerConfig, updateConfig) change the auction, the sale limits and a token's clock settings, not the signer; no external function writes _allowancesSigner, and setAllowancesSigner(address) is absent from the runtime code; this is why the root issue is fixed-signer, not rotate-signer-before-migrating.
- Ruled out: a direct path for the owner to give free clocks: purchaseFreeOfCharge is capped by freeQuota, which is 0 and locked at the block (sellerConfig: 455, 0, 1, 0, false, true, true); publicMint is the paid sale, another act.
- Ruled out: path closed: 247 clocks exist, below the gift cap of 1,024, claimGift has no pause guard, and the signer is a live account (nonce 213).
- Ruled out: a signature another party relied on (rechecked later): a gift is a free mint; its holder gave nothing for it, so a voided gift is a notice, not a rated finding.
- Ruled out: breaks by itself: the recovery goes through OpenZeppelin ECDSA with no fixed gas amount; the dossier lists no replays and no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
