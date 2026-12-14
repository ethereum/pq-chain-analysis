---
id: contract-a0f7da08-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer have orders filled
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a maker moves its own account to real code; it then cannot have orders filled here.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Deploy a version that asks makers whose accounts take real code through ERC-1271, and tell them to trade
  before they move.
evidence_level: bytecode
checks:
- id: code
  code: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  is: contract
  bytes: 14967
  says: the address holds 14,967 bytes of its own runtime code
  for:
  - notes
- id: impl
  storage: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: sel-fill
  selector: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: fillAsk((uint8,address,address,uint256,uint256,uint256,address,uint64,uint256),bytes)
  says: the code has the entry that fills an ask against a signature
  for:
  - what
- id: sel-bid
  selector: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: acceptBid((uint8,address,address,uint256,uint256,uint256,address,uint64,uint256),bytes)
  says: the code has the entry that accepts a bid against a signature
  for:
  - evidence-1
  - what
- id: sel-cancel
  selector: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: cancel((uint8,address,address,uint256,uint256,uint256,address,uint64,uint256))
  says: the code has a cancel entry that takes no signature
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature entry
  for:
  - evidence-2
  - what
- id: gas
  bytecode: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  has: 60015afa15
  says: the one ecrecover call is given all gas (PUSH1 1; GAS; STATICCALL; ISZERO), not a constant
  for:
  - what
- id: mask
  bytecode: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  has: 5f516001600160a01b0316
  says: the recovered word is masked to its low 160 bits, so the answer is an address
  for:
  - notes
- id: badmaker
  bytecode: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  has: 626164206d616b6572207369676e6174757265
  says: the code reverts bad maker signature, its message for a recovery that returns nothing
  for:
  - what
- id: badsig
  bytecode: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  has: 626164207369676e6174757265
  says: the code reverts bad signature when the signature is not 65 bytes long
  for:
  - notes
- id: domain
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: domainSeparator()(bytes32)
  is: '0xc4ee664b4b3b873e44e1297d725cea1a3b8c0d0445fe0c195e7aad7bbd523806'
  says: the exchange has an EIP-712 domain separator at the block
  for:
  - what
- id: orderhash
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0x6cf1d0bb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f100'
  is: '0x57e52196b723623fc75616c8c07e6cf049544a881582c205f25a51cfd2944c3f'
  says: hashOrder returns the EIP-712 digest this card's bid was signed over
  for:
  - evidence-1
  - what
- id: bid-ok
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0xb6ce7d1f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000414fe9d9d0902b13585250e1cc3af898b5c7a4ded5b421146ae72f72195d10a0ac0828025f6ab397ea16446c362025bc59e55d2398d582a18e11210c42f032bd001c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ERC20: transfer amount exceeds allowance'
  says: a bid signed by its maker passes the signature check and reaches the pull of the maker's USDC
  for:
  - evidence-1
  - what
- id: bid-wrong
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0xb6ce7d1f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000414fe9d9d0902b13585250e1cc3af898b5c7a4ded5b421146ae72f72195d10a0ac0828025f6ab397ea16446c362025bc59e55d2398d582a18e11210c42f032bd001c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: bad maker signature
  says: the same signature under another maker is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bid-empty
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0xb6ce7d1f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f10000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: bad signature
  says: a bid with no signature is refused
  for:
  - what
- id: cancel-maker
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0xa837687300000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f100'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: the maker cancels the order by a direct call, with no signature
  for:
  - evidence-3
  - what
- id: cancel-other
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  data: '0xa837687300000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000bc4ca0eda7647a8ab7c2061c2e118a18a936f13d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006553f100'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: not maker
  says: another account cannot cancel the maker's order
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  fn: owner()(address)
  is: '0x3c6a0064ba8ea2f907981e9e493c58679a0d83bb'
  says: the owner is one address, which configured the fees
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39'
  is: '0'
  says: the exchange holds no ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-89, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The address is a signed-order exchange whose acceptBid and fillAsk recover the order''s signer with
    ecrecover and require it to equal the maker named in the order, with neither ERC-1271 selector in the code;
    a bid signed by a key passes and pulls the maker''s USDC, the same signature under another maker is refused,
    and cancel cancels for the maker with no signature. A maker whose account takes real code can no longer have
    orders filled and an EIP-7702 delegation keeps working: a migration notice, INFORMATIONAL. The issue moves from
    signed-shortcut-lost to entry-by-own-signature-only (PQ-21) because the only direct order call cancels an order
    instead of placing one, so the maker''s own signature is the only way in. The code is unverified, so the function
    names come from the selector database and the card is bytecode evidence and stays a candidate. The filing check
    first rejected a Reviewer-notes sentence that had the two revert messages swapped; the notes now say bad maker
    signature for a recovery that returns nothing or another address and bad signature for a signature that is not
    65 bytes long, and the check accepted the card after that correction.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card holds at block 26,438,999: the exchange has one ecrecover site, reached from fillAsk and acceptBid, that recovers the order's signer and compares it with the maker named in the order; neither ERC-1271 selector is in the code, a bid signed by a key passes the check and pulls the maker's USDC while the same signature under another maker is refused, and cancel cancels for the maker with no signature. The revert messages are now stated correctly."
  claims: "262a586e658cd4ab0108ba41ef5114526aa3324587616c79c927e8923a6c97f1"
related: []
---

## What happens

This exchange fills orders a maker signs off chain: the recovered signer must be the maker named in the order. A maker whose account takes real code can no longer have orders filled; an EIP-7702 delegation keeps working. A maker can still cancel an order by calling directly.

## Evidence

- [acceptBid](https://etherscan.io/address/0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39#code) takes a bid its maker signed and pulls the maker's USDC; the same signature under another maker is refused.
- [The exchange](https://etherscan.io/address/0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39#code) has no ERC-1271 entry, so a maker whose account takes real code is never asked another way.
- [cancel](https://etherscan.io/address/0xa0f7da089b1562ba7576a37953e40fa8fd2b4e39#code) cancels an order for its maker with no signature; another account's call reverts not maker.

## Reviewer notes

### Mechanism

The runtime code has one ecrecover site, reached from fillAsk and acceptBid: it is given all gas (PUSH1 1; GAS; STATICCALL) and its answer is masked to 160 bits. Both functions decode the order tuple and a signature, hash the order with the EIP-712 domain that domainSeparator() returns and a fixed order typehash, and compare the recovered address with the order's maker: a recovery that returns nothing or an address other than the maker reverts bad maker signature, and a signature that is not 65 bytes long reverts bad signature. hashOrder(order) returns that same digest: the bid signed with key 0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf over hashOrder's answer passes the check and reaches the ERC-20 pull of the maker's USDC, and the same signature under another maker is refused. cancel(order) writes the order's slot when msg.sender is the maker, with no signature, and another caller gets not maker. Neither isValidSignature selector is in the code. The address is not a proxy and holds its own code; the study's family holds this one address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code, so a maker whose account takes real code is never asked another way.
- Ruled out: A fixed gas amount: the recovery forwards all gas (PUSH1 1; GAS; STATICCALL) and no constant is given to it, so the activation-day gas rise is not this row's issue.
- Ruled out: A signature another party relied on earlier: the maker's signature is checked in the same call that uses it, so no party acted on it before.
- Ruled out: The signed-shortcut notice: the contract has no entry that places an order from the caller; the only direct order call is cancel, which cancels rather than places.
- Ruled out: A proxy or an unused implementation: the EIP-1967 implementation slot is empty and the address holds 14,967 bytes of its own runtime code.
- Ruled out: A closed path: acceptBid runs at the block, as the accepted-signature check shows.
- Ruled out: The ask side's accepted-signature evidence: fillAsk needs msg.value, which a read-only check cannot send, so the accepted-signature evidence comes from acceptBid.
- Ruled out: Another address running this code: the study's family holds this one address.
- Ruled out: A name or a team: the code is unverified and answers no name(), so the card names neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
