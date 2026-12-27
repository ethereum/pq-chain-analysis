---
id: mintrich20nftcontract-85eb20b6-fixed-signer
format: 2
title: MintRich token's reward fees lock if its fixed signer moves to real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the rewards signer moves to real code; the key is a constant and the clone is fixed.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  name: MintRich20NFTContract
  code: verified
  code_url: https://etherscan.io/address/0x84e5e9bf7b6fa562e32b2a4ed2bca59d9dfb8401#code
  proxy_of: '0x84e5e9bf7b6fa562e32b2a4ed2bca59d9dfb8401'
  copies: 3
  family: "0x81c372c9bd8d4a7bf8edcf91cc585bdf42679a163d5ab0d32a13f18a2481958c"
  upgradeable: 'no'
  admin: '0xfd95c4496a60272fc7dd6ae9d10896790955fc9c'
value:
  usd: 12
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the rewards signer's account free of real code (an EOA or EIP-7702 delegation) while unclaimed fees
  remain.
evidence_level: source
checks:
- id: ecr
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRich20NFTContract.sol
  line: 242
  has: require(_verfySigner(recipient, totalRewards, _v, _r, _s) == REWARDS_SIGNER, "Invalid signer");
  says: a claim needs the recovered signer to equal REWARDS_SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRich20NFTContract.sol
  line: 265
  has: _signer = ECDSA.recover(
  says: the signer is recovered with ECDSA only
  for:
  - what
- id: signer
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRichCommonStorage.sol
  line: 23
  has: address internal constant REWARDS_SIGNER = 0xD23430aA3546c245c03eC1d3a2ab5D80CD98607E;
  says: the rewards signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: router
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRich20NFTContract.sol
  line: 239
  has: require(msg.sender == ROUTER_ADDRESS, "Invalid caller");
  says: only the router may call claimRewards
  for:
  - notes
- id: pay
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRich20NFTContract.sol
  lines:
  - 248
  - 255
  has: recipient.sendValue(toClaim);
  says: a valid claim sends the claimer its share of the unclaimed fees
  for:
  - action
  - evidence-1
  - what
  - whose
- id: liq
  source: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  file: src/rich/MintRich20NFTContract.sol
  line: 137
  has: uint256 liquidityETH = saleBalance();
  says: closing the sale spends the curve reserve only, not the fees
  for:
  - what
- id: signercode
  code: '0xd23430aa3546c245c03ec1d3a2ab5d80cd98607e'
  is: empty
  says: the rewards signer is an ordinary key at the block
  for:
  - action
  - what
- id: clone
  code: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  is: contract
  bytes: 45
  says: a 45-byte EIP-1167 clone with a fixed implementation
  for:
  - justification
- id: phase
  call: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  fn: salePhase()(uint8)
  is: '0'
  says: the sale is PUBLIC, open
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  is: '6651135898766022'
  says: the contract holds 0.0067 ETH
  for:
  - what
- id: fees
  call: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  fn: totalFees()(uint256)
  is: '5331177224474212'
  says: fees collected
  for:
  - what
  - whose
- id: claimed
  call: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  fn: claimedFees()(uint256)
  is: '62183694508148'
  says: fees already paid out by signed claims; the rest, 0.0053 ETH, is unclaimed
  for:
  - what
  - whose
- id: salebal
  call: '0x85eb20b63bd55b06501eedceef3c7516d4963b65'
  fn: saleBalance()(uint256)
  is: '1382142368799958'
  says: the curve reserve; with the unclaimed fees it equals the balance exactly
  for:
  - what
  - whose
- id: routerimpl
  storage: '0x6441d3675d4d04722a1e8d512b7863da85b88294'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000da63b27cb5ff2cbbbf8779e9e8c9a83be4b3de2e'
  says: the router is an ERC-1967 proxy of 0xda63b27c
  for:
  - notes
- id: routercaller
  call: '0x6441d3675d4d04722a1e8d512b7863da85b88294'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xc3c29c410000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798000000000000000000000000000000000000000000000000000000000000000100000000000000000000000085eb20b63bd55b06501eedceef3c7516d4963b65'
  reverts_with: Invalid signer
  says: any address may send a claim through the router; it reaches claimRewards and fails only at the signer check
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-85eb20b6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the team cannot settle pending claims, because the router claims only for msg.sender
    and fees keep accruing while the sale is open; the card should tell the rewards signer''s holder not to move
    the key to real code (keep an EOA or an EIP-7702 delegation) while any MintRich token holds unclaimed fees,
    and tell claimers to claim (the card was edited after this answer)'
- who: reader-196, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter disagreed on the action: claimers send their own claims, so the team cannot settle them;
    I replaced the action. The card check then rejected unfixed third-party as unproven (who sends claims). I answered
    the open question with check routercaller: an eth_call from an arbitrary address through the router''s claim
    function reaches claimRewards and reverts only with ''Invalid signer'' (line 242), so claimers send and cannot
    make the signer vouch; third-party holds, and the card is confirmed. Corrected by reader-196'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: routercaller: a claim from arbitrary 0x1111 through router 0x6441d367 reverts only 'Invalid signer', with no claimer in calldata; REWARDS_SIGNER constant (CommonStorage:23): third-party"
  claims: "3ca01814fdc77c4802939389096a9792314d0704804d275efc54388dc1a70ea3"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "a79d25aa195481d3c458b176fc1639c3da5a82d0336665a1bf488fb4d7e31011"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and header facts re-ran ok, no other card covers this issue; the admin spends only saleBalance, not the fees, and the signer is a constant: CRITICAL by R3/R4."
  claims: "a79d25aa195481d3c458b176fc1639c3da5a82d0336665a1bf488fb4d7e31011"
related: []
---

## What happens

This MintRich token's sale is open; of its 0.0067 ETH, 0.0053 ETH is unclaimed trading fees. Fees leave only through reward claims signed by one key fixed in the code. If that key's account takes real code, no claim passes and the claimers, who cannot make it vouch, lose their fees.

## Evidence

- [claimRewards](https://etherscan.io/address/0x85eb20b63bd55b06501eedceef3c7516d4963b65#code) requires the recovered signer to equal the constant REWARDS_SIGNER before paying the claimer.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0x84e5e9bf (MintRich20NFTContract), with no upgrade path. claimRewards (lines 232-256) may be called only by the constant ROUTER_ADDRESS 0x6441d367 (line 239, MintRichCommonStorage.sol line 84). It recovers an EIP-712 MintRichRewards(recipient, totalRewards) signature with ECDSA.recover (lines 265-279) and requires the result to equal the constant REWARDS_SIGNER 0xd23430aa (line 242; MintRichCommonStorage.sol line 23), then pays the claimer totalRewards minus what it already claimed, capped by totalFees - claimedFees, with sendValue (all gas). At the block salePhase is PUBLIC (0), so buy and sell run; they pay along the bonding curve, and processSaleClosed (admin only, after close) spends saleBalance() only (line 137). The ETH balance, 6,651,135,898,766,022 wei, equals saleBalance() 1,382,142,368,799,958 plus totalFees - claimedFees 5,268,993,529,966,064 exactly, so the fee pool leaves only through claimRewards. claimedFees is above 0, so claims signed by this key have passed. The signer has no code and nonce 0 at the block. The router's claim function (selector 0xc3c29c41) has no caller gate: a claim sent from an arbitrary address reaches the token's claimRewards and fails only at its signer check, so claimers send their own claims and cannot make the signer vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for the signer: _verfySigner calls ECDSA.recover only (lines 265-279) and claimRewards compares its result with the constant (line 242).
- Ruled out: a setter or upgrade for REWARDS_SIGNER: it is a constant, and the address is a 45-byte clone of fixed code.
- Ruled out: the path closed for good: salePhase is PUBLIC and claimedFees is above 0, so claims have passed and can pass again.
- Ruled out: a signature others already acted on (a rated issue): a claim pays rewards for fees already collected; nothing shows a claimer acting on a voucher in a way it cannot undo, so this stays a notice.
- Ruled out: an admin exit for the fees: processSaleClosed spends saleBalance() only (line 137), and the balance equals saleBalance() plus the unclaimed fees.
- Ruled out: the ERC-20 permit inherited from OpenZeppelin: holders can also approve directly; a separate shortcut, not this card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
