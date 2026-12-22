---
id: kongbucks-be9e5936-signed-shortcut-lost
format: 2
title: Kongbucks holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  name: KongBucks
  code: verified
  code_url: https://etherscan.io/address/0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  line: 318
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  lines:
  - 447
  - 452
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner
  says: permit reverts unless the recovered address equals the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  lines:
  - 708
  - 717
  has: _permit(owner, spender, value, deadline, v, r, s);
  says: the external permit calls _permit
  for:
  - what
- id: approve
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  lines:
  - 190
  - 192
  has: return _approve(msg.sender, spender,tokens);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: name()(string)
  is: Kongbucks
  says: the token's name on chain is Kongbucks
  for:
  - what
- id: symbol
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: symbol()(string)
  is: KB
  says: the token's symbol is KB
  for:
  - what
- id: deposited
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: amountDeposited()(uint256)
  is: 6900000000
  says: 69 KB (8 decimals) were credited to holders by deposit
  for:
  - what
- id: v1-held
  call: '0xb6ed7644c69416d67b522e20bc294a9a9b405b31'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  is: 6900000000
  says: the address holds the 69 deposited 0xBitcoin v1 tokens
  for:
  - what
- id: deposit-line
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  lines:
  - 681
  - 684
  has: amountDeposited = amountDeposited + (amount);
  says: deposit credits the depositor and counts the amount
  for:
  - what
- id: no-mint
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: lastRewardEthBlockNumber()(uint256)
  is: 0
  says: no mint has ever succeeded at this address
  for:
  - what
- id: minted
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: tokensMinted()(uint256)
  is: 1083590000000000
  says: the mined count carried over from v1
  for:
  - what
- id: era-cap
  call: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  fn: maxSupplyForEra()(uint256)
  is: 1575000000000000
  says: the era cap is above the mined count, so mintTo can still pay
  for:
  - what
- id: mint-cap
  source: '0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589'
  file: KongBucks.sol
  lines:
  - 555
  - 572
  has: require(tokensMinted <= maxSupplyForEra);
  says: mintTo is open to any caller with a proof of work, capped only by the era supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-be9e5936, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kongbucks: ECDSA-only permit, direct approve stays; in use (69 KB deposited); PoW mint open;
    deposited 0xBitcoin has no exit for anyone, unpriced, so $0 with whose empty: INFORMATIONAL notice, refuter
    agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (KongBucks.sol:708) requires ecrecover == owner (448, 318) with no ERC-1271 selector; approve (190) sets the same allowance directly. No pause or owner, so PQ-19 holds and the card is not a duplicate."
  claims: "e4a78b9827756ca48e0146e529aabcc434ca4468da59a59da1e62a6ec8a6a84f"
related: []
---

## What happens

The Kongbucks (KB) token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Holders have 69 KB from deposits; nobody has mined here yet, but anyone still can.

## Evidence

- [permit](https://etherscan.io/address/0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbe9e59365ff39aa1043ab6cfde94b4c7609bb589#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (KongBucks.sol line 708) calls _permit, which builds the EIP-712 digest with the holder's nonce and requires EIP712.recover(...) == owner (line 448); ECRecover.recover calls the ecrecover builtin with all gas (line 318) and reverts on a zero result (line 319). Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts; an EIP-7702 delegated account still recovers. Neither ERC-1271 selector is in the runtime code. approve (line 190) sets msg.sender's allowance directly, and approveAndCall does the same with a callback. The contract is not a proxy and has no owner. Supply: balances come only from deposit (line 683, burning 0xBitcoin v1 tokens through receiveApproval) and from proof-of-work mintTo. amountDeposited is 6,900,000,000 base units (69 KB, 8 decimals), matching the 0xBitcoin balance this address holds; lastRewardEthBlockNumber is 0, so mintTo has never succeeded here. mintTo stays open: tokensMinted (1,083,590,000,000,000, carried over from v1) is below maxSupplyForEra (1,575,000,000,000,000) and line 572 only caps at that. totalSupply() is a constant 21,000,000 KB set in the constructor, not the circulating amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: recovery uses Solidity's ecrecover builtin, which forwards all gas (line 318).
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code.
- Ruled out: an unused address: 69 KB were credited by deposit (amountDeposited), and the address holds the matching 0xBitcoin.
- Ruled out: copies: the dossier lists none; this card covers this address only.
- Ruled out: value: the 69 0xBitcoin held are unpriced and there is no function to withdraw them; whose is left empty as value.usd is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
