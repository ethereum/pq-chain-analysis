---
id: mxncb-1de2438a-signed-shortcut-lost
format: 2
title: MXNCB holders lose plain signed transfers after migrating to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose plain signed transfers; direct token transfers remain available. Callbacks
  are excluded.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  name: MXNCB
  code: verified
  code_url: https://etherscan.io/address/0x1de2438a09ef957ccfc22b7234ac35f36aa726e0#code
  copies: 14
  family: 3aa69d4807f63d94474af6d5262af9ff
  upgradeable: 'no'
  admin: '0x7939d6011e854da49b74667c8574563f7e0956e8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to replace plain signed transfers with direct transfer calls before migration; assess callback
  integrations separately.
evidence_level: source
checks:
- id: signed
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 892
  - 914
  has: require(from == _from,'Invalid sender1');
  says: The signed transfer recovers the specified holder before doTransfer.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 179
  - 221
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA uses ecrecover and rejects failed recovery without an account-signature fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 521
  - 524
  has: _transfer(_msgSender(), recipient, amount);
  says: The holder can transfer tokens directly without signing an ECDSA message.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 613
  - 622
  has: '_balances[sender] = _balances[sender].sub(amount, "ERC20: transfer amount exceeds balance");'
  says: Direct transfer checks addresses and balance and updates token balances.
  for:
  - notes
- id: relay-guards
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 826
  - 866
  has: function myTransferFrom(address from, address to, uint256 amount) public onlyOwner
  says: Relays have recipient, balance, owner and allowance guards.
  for:
  - notes
- id: callbacks
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 917
  - 945
  has: doTransfer(from, _to, _value, _fee, msg.sender);
  says: Signed callbacks use the same transfer guards and require a successful recipient contract call.
  for:
  - action
  - what
- id: callback-direct
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 979
  - 987
  has: doTransfer(msg.sender, _to, _value, 0, address(0));
  says: The direct callback helper also reaches the owner-gated transfer mechanism.
  for:
  - action
  - what
- id: mint
  source: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  file: MXNCB.sol
  lines:
  - 808
  - 819
  has: _mint(recipient, amount);
  says: The owner can create balances with mint.
  for:
  - evidence-2
  - what
- id: supply
  call: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  fn: totalSupply()(uint256)
  is: 0
  says: No tokens are issued at the block.
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  fn: owner()(address)
  is: '0x7939d6011e854da49b74667c8574563f7e0956e8'
  says: This account controls minting and relay calls.
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x7939d6011e854da49b74667c8574563f7e0956e8'
  is: empty
  says: The minting owner is an account without code.
  for:
  - evidence-2
  - what
- id: token-name
  call: '0x1de2438a09ef957ccfc22b7234ac35f36aa726e0'
  fn: name()(string)
  is: Pesos Mexicanos
  says: The token identifies itself as Pesos Mexicanos.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1de2438a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/action: Limit the PQ-19 claim and direct-transfer advice to plain token transfers. The
    signed callback path does not have an equivalent direct callback available to arbitrary holders because its
    direct helper is owner-gated. (the card was edited after this answer)'
- who: reader-150, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MXNCB recovers holders for plain signed transfers and retains direct ERC20 transfer. Reader narrowed
    title, action and public text to plain transfers, resolving the refuter objection by excluding callback operations
    whose direct helper has another gate. Transfers are not active at the block and owner minting is disclosed.
    PQ-19 INFORMATIONAL depends on holder migration; prepare direct transfers and assess callbacks separately.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Plain signed transfers recover the holder and direct transfer debits that holder; the corrected notice excludes callbacks and discloses dormant supply with owner minting."
  claims: "7e40407cf63507126230c9f9492ff6a4274cbe91d026f16473fc77ce72bedd55"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Plain signed transfers recover the holder and direct transfer debits that holder; the corrected notice excludes callbacks and discloses dormant supply with owner minting."
  claims: "7e40407cf63507126230c9f9492ff6a4274cbe91d026f16473fc77ce72bedd55"
related: []
---

## What happens

MXNCB transfers are not active at the block: supply is zero; the owner can mint tokens. Under EIP-8151, migrating holders lose plain signed transfers but retain direct transfer. This excludes callback operations. EIP-7702 delegations keep signature recovery.

## Evidence

- [Signed transfers](https://etherscan.io/address/0x1de2438a09ef957ccfc22b7234ac35f36aa726e0#code) recover the holder; direct transfer debits the caller instead.
- [Minting](https://etherscan.io/address/0x1de2438a09ef957ccfc22b7234ac35f36aa726e0#code) is owner-controlled; totalSupply is zero at the block.

## Reviewer notes

### Mechanism

transferPreSigned recovers the holder and calls doTransfer. Recovery rejects an empty precompile result. doTransfer checks recipient and balance including fees, then invokes owner-gated myTransferFrom; this relay is restricted to the owner and requires its allowance toward the holder. Ordinary ERC20 transfer instead debits msg.sender with no signature. transferAndCallPreSigned also recovers the holder and uses doTransfer, then calls a contract recipient; its direct counterpart transferAndCall shares the owner gate and is not a general holder callback alternative. This notice describes ordinary token transfers, not unrestricted callback equivalence. Supply is zero at the block; owner-only mint can create balances. The owner is an account without code. No positive-value transfer is asserted to be running at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: The verified deployed contract is MXNCB, not the old row's CNYCB label; its constructor names Pesos Mexicanos.
- Ruled out: ERC-1271 fallback: ECDSA.recover directly uses ecrecover and rejects failure; the signed entry points do not call the holder.
- Ruled out: A permanently closed transfer path: supply is zero, but owner-only mint remains available. No pause, sale window or supply cap guards these transfer functions.
- Ruled out: General callback equivalence is not claimed: transferAndCall and the signed relay both reach owner-gated myTransferFrom. The direct ERC20 transfer is independent of that gate.
- Ruled out: No fork replay is supplied in this dossier; the migration conclusion is source-based, not an executed regression claim. Holdings of unpriced assets are not assessed or described.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
