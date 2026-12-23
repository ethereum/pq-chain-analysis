---
id: samemoontoken-c192c600-signed-shortcut-lost
format: 2
title: SameMoonToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  name: SameMoonToken
  code: verified
  code_url: https://etherscan.io/address/0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5#code
  proxy_of: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  file: ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 70
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  file: ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, given all remaining gas
  for:
  - what
- id: approve
  source: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  file: ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  fn: approve(address,uint256)
  says: the implementation's code has a direct approve
  for:
  - notes
- id: no-1271
  selector: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-ok
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6eD013B6302fc1F2f3526A3F72026AE78Cd63E77'
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  - '1000'
  - '2000000000'
  - 27
  - '0xcd60885da153a2bbe74da70245640b433a61570fb9db934111a4d6b8eeaadebc'
  - '0x2e521468cff28a13f9a9fc6527bde93d6e0124c278b60572654a37cb9082dd99'
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: a permit signed by an account without code goes through at this clone
  for:
  - what
- id: permit-no-1271
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000c1a0'
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  - '1000'
  - '2000000000'
  - 27
  - '0xcd60885da153a2bbe74da70245640b433a61570fb9db934111a4d6b8eeaadebc'
  - '0x2e521468cff28a13f9a9fc6527bde93d6e0124c278b60572654a37cb9082dd99'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  override:
    '0x000000000000000000000000000000000000c1a0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same signature with another owner reverts, even with code there that answers ERC-1271
  for:
  - notes
- id: approve-ok
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  - '1000'
  from: '0x6eD013B6302fc1F2f3526A3F72026AE78Cd63E77'
  is: true
  override:
    '0x6ed013b6302fc1f2f3526a3f72026ae78cd63e77':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account with real code sets its own allowance by a direct approve
  for:
  - evidence-2
  - what
- id: clone
  code: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  is: contract
  bytes: 45
  says: the address runs a 45-byte EIP-1167 clone
  for:
  - evidence-3
- id: clone-target
  bytecode: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  has: c0b8cbe04e69fdcafa61f7fd88b401a906a11df5
  says: the clone's code names the implementation it delegates to
  for:
  - notes
- id: owner
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'ownership is renounced: nobody can call the owner-only functions'
  for:
  - evidence-3
  - what
- id: supply
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens exist at the block
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: decimals()(uint8)
  is: 18
  says: 18 decimals, so the 1e27 supply is 1,000,000,000 tokens
  for:
  - evidence-3
- id: holder
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '999999999999224571969385127'
  says: one contract holds almost the whole supply
  for:
  - evidence-3
  - what
- id: name
  call: '0xc192c600a1ff6ddc0d3040ae803a21d938719af3'
  fn: name()(string)
  is: test
  says: the token's on-chain name is test
  for:
  - evidence-3
- id: impl-empty
  call: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation holds no supply of its own
  for:
  - notes
- id: disable-init
  source: '0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5'
  file: SameMoonToken.sol
  line: 20
  has: _disableInitializers();
  says: the implementation's constructor locks its own initializers
  for:
  - notes
- id: second-clone
  call: '0xc32d1bf12430fa44e6efb9c80b6994039829c865'
  fn: totalSupply()(uint256)
  is: '999976760961964000000000000'
  says: the other address running this code has a supply of its own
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
- who: r-c192c600, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The clone''s permit sets an allowance only when ECDSA recovers the holder named in the call, with
    no ERC-1271, while the direct approve still writes the caller''s own allowance, so a holder whose account takes
    real code loses only the signed shortcut. PQ-19 and INFORMATIONAL fit. The clone is the address in use (supply
    1e27, owner renounced, one contract holding almost all); the implementation holds nothing. Refuter agreed, re-running
    the permit and a direct approve from a caller with code.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets an allowance only on an ECDSA recovery while the direct approve still writes the caller's own allowance. PQ-19 and INFORMATIONAL fit; the clone is the address in use."
  claims: "0dc489baedbe49126e5fbc8edbc028bc6d66e22403f01f668293060aeae3094c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets an allowance only when ECDSA recovers the named holder; an owner with ERC-1271-answering code is still refused; approve needs no signature; every check holds"
  claims: "24d1c7fb0f962e9de458f16776505fdfca42f0bb216320a8beda7a47ebbd308e"
related: []
---

## What happens

The token sets an allowance when a holder calls approve, or when a permit signature recovers the holder named in the call. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. Ownership is renounced and one contract holds almost all the supply.

## Evidence

- [permit](https://etherscan.io/address/0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5#code) sets an allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5#code) sets the caller's own allowance with no signature, also from an account with real code.
- [The token](https://etherscan.io/address/0xc192c600a1ff6ddc0d3040ae803a21d938719af3#readContract) is a 45-byte clone called test: 1,000,000,000 tokens, owner zero, one contract holding almost all.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all remaining gas (ECDSA.sol line 190), reverts unless the signer equals the owner argument, and sets that owner's allowance. No branch asks the owner's code, and neither ERC-1271 selector is in the implementation's runtime code. approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance with no signature. This address is a 45-byte EIP-1167 clone that delegates every call to 0xc0b8cbe04e69fdcafa61f7fd88b401a906a11df5. At block 26,438,999 the clone's name() is "test", its total supply is 1,000,000,000 tokens, its owner is the zero address, 999,999,999.999224571969385127 tokens sit at 0x000000000004444c5dc75cB358380D2e3dE08A90 and 775,428,030,614,873 units sit at 0x000000000000000000000000000000000000dEaD. A permit signed by an account without code goes through at the clone; the same signature with another owner argument reverts, also when that owner is given code that answers the ERC-1271 magic value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 47-70), neither isValidSignature selector is in the implementation's code, and the same signature with an owner given ERC-1271-answering code still reverts.
- Ruled out: a failure with nobody migrating: ECDSA.recover gives the precompile all remaining gas (ECDSA.sol line 190), so no fixed gas amount breaks on activation day.
- Ruled out: another signed path: the only recovery in the code is permit; the LayerZero send path takes no signature.
- Ruled out: the implementation on its own: its constructor locks its initializers (SameMoonToken.sol line 20) and its total supply is 0, so no token exists there and this card is about the clone.
- Ruled out: the second clone 0xc32d1bf12430fa44e6efb9c80b6994039829c865: it runs the same code with a supply of its own, so it is another address to judge, not this card.
- Ruled out: an upgrade or a live owner that could replace the code: this address is a 45-byte clone with a fixed target and its owner is the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4877: the check permit-no-1271 puts its ERC-1271 stub at an ordinary address without code, no longer at the precompile 0x03, where the stub need not run.
