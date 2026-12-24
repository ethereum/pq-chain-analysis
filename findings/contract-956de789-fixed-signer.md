---
id: contract-956de789-fixed-signer
format: 2
title: Purchases stop if the sale's fixed signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  code: bytecode
  code_url: https://etherscan.io/address/0x956de789315ca4838c7ea2cd87d689a6c594134b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a sale contract with a replaceable signer before moving the hot wallet account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: '60006001878787876040516000815260200160405260'
  says: the code prepares a STATICCALL to the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 611c7c565b90507f0000000000000000000000003ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146115da57
  says: the recovered signer is compared with 0x3ab9e9c7...a04f, a constant in the code, and the call reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel1
  selector: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: purchase(uint256,uint256,address,uint256,address,uint256,uint256,(bytes32,bytes32,uint8))
  says: the code has the signed purchase function with a token
  for:
  - what
- id: sel2
  selector: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: purchase(uint256,uint256,address,uint256,uint256,(bytes32,bytes32,uint8))
  says: the code has the signed purchase function with ETH
  for:
  - what
- id: noupgrade
  selector: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: noupgrade2
  selector: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - what
- id: hot
  call: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: hotwallet()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the hot wallet is 0x3ab9e9c7...a04f
  for:
  - action
  - evidence-2
- id: owner
  call: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  fn: owner()(address)
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the owner is the same address as the hot wallet
  for:
  - action
  - evidence-2
- id: keycode
  code: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: fee-calc
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 600060646003548a61170b919061374056
  says: the fee is the purchase amount times storage slot 3, divided by 100
  for:
  - what
- id: fee-rate
  storage: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: slot 3, the fee percentage, is 10
  for:
  - what
- id: seller-eth
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 60008873ffffffffffffffffffffffffffffffffffffffff16828b611771919061379a565b60405161177d90612fb5565b60006040518083038185875af1
  says: for ETH, the amount minus the fee is sent by CALL to the address argument of the purchase, before the fee
    goes to the hot wallet
  for:
  - what
- id: seller-token
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 5b61190d3389838c6118e6919061379a56
  says: for tokens, the amount minus the fee is pulled from the caller to the address argument of the purchase
  for:
  - what
- id: fee-eth
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 7f0000000000000000000000003ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff168260405161184790612fb5565b60006040518083038185875af1
  says: for ETH, the fee is sent by CALL to the constant hot wallet address
  for:
  - evidence-2
  - what
  - whose
- id: fee-token
  bytecode: '0x956de789315ca4838c7ea2cd87d689a6c594134b'
  has: 337f0000000000000000000000003ab9e9c755476e6b560330e732fd3457a295a04f838d
  says: for tokens, the fee is pulled from the caller to the constant hot wallet address
  for:
  - evidence-2
  - what
  - whose
- id: "who-sends"
  tx: "0xdf4ece8ba8a26a098c62a361ca0d31d280483f1be5934a7ac87a050105fb5ec6"
  to: "0x956de789315ca4838c7ea2cd87d689a6c594134b"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-956de789, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: purchases do not send the buyer''s ETH or tokens to the hot wallet; 90% goes to the address
    named in the signed purchase and the hot wallet gets a 10% fee (slot 3 = 10); evidence-2: the hot wallet is
    the fee recipient, not the payment recipient; the card should say it receives the sale''s fee (the card was
    edited after this answer)'
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified sale contract (CoinpayerCollectibles in its revert strings) accepts a purchase
    only with an ECDSA signature from hot wallet 0x3ab9...a04f, a PUSH32 constant with no setter, proxy or DELEGATECALL.
    If that account takes real code, every purchase reverts. Re-rated from HIGH to INFORMATIONAL PQ-17 (a migration
    notice: nothing breaks unless the key holder migrates); the action is a new deployment. The earlier bulk removal
    (''no ecrecover call'') was wrong: the precompile is called at 0x1f06. Correction after the refuter: the buyer
    pays the address named in the signed purchase and the hot wallet takes only a 10% fee (slot 3 = 10); what-1,
    evidence-2 and the mechanism now say so, backed by the refuter''s fee-calc, fee-rate, seller-eth and seller-token
    checks and fee-eth and fee-token. Stays a candidate: the code is unverified.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both purchase selectors reach 0x141d, where the ecrecover result must equal PUSH32 0x3ab9e9c7...a04f; no setter, proxy, upgrade or ERC-1271 path; hotwallet/owner/fee checks pass."
  claims: "35738044d5157e674b8b3a5f783d4b8bc10320f4518d4893e62e72eacd836450"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "566d513c5d5a0c4155c32069517570a042863fddd2a317dc06ededacb6cd5535"
related: []
---

## What happens

A purchase needs a signature from one hot wallet key fixed in the code; the buyer pays the address named in it, less a 10% fee to that wallet. If that account moves to real code, every purchase is refused and the key cannot be replaced. Buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x956de789315ca4838c7ea2cd87d689a6c594134b#code) recovers the purchase signature with ecrecover and reverts unless it equals a key written into the code.
- The [same key](https://etherscan.io/address/0x3ab9e9c755476e6b560330e732fd3457a295a04f) is the contract's owner and takes the sale's fee, and has no code at the block.

## Reviewer notes

### Mechanism

Both purchase functions (selectors 0x5be307b1 with a token, 0x9e293086 with ETH via CALLVALUE) jump into one internal routine at 0x141d. It builds the digest, calls the routine at 0x1c7c (OpenZeppelin ECDSA.recover: tryRecover with the s and v checks, STATICCALL to precompile 0x01 at 0x1f06-0x1f3b), and at 0x154d compares the result with an immutable PUSH32 0x3ab9e9c7...a04f, reverting otherwise. The fee is the amount times slot 3 (10) over 100 (0x16fa); the amount minus the fee goes to the purchase's address argument (ETH by CALL at 0x174d, tokens by transferFrom from the caller at 0x18d5), and the fee to the same constant, which hotwallet() returns (ETH by CALL at 0x1804, tokens by transferFrom at 0x1912). owner() returns the same address, an account with no code and nonce 49 at the block. The contract has no proxy slots, no DELEGATECALL and no upgrade function, so the signer can change only by a new deployment. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier removal ('no call to the ecrecover precompile'): wrong; the code at 0x1f06 pushes address 1 and STATICCALLs it with all gas, so the recovery is reached and its gas is not fixed.
- Ruled out: an ERC-1271 or code-size path for the signer: the recovered address goes straight into an equality check with the constant at 0x154d; no isValidSignature selector is used on that path.
- Ruled out: a purchase without signature: both purchase selectors reach the same signature check; the owner functions only set fee, stake, iteration and limits.
- Ruled out: funds locked: the contract holds no ETH or priced tokens at the block; payments go straight to the hot wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
