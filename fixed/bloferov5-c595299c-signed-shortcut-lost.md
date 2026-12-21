---
id: bloferov5-c595299c-signed-shortcut-lost
format: 2
title: Blofero token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  name: BloferoV5
  project: blofero
  code: verified
  code_url: https://etherscan.io/address/0x8874c40ff360363b421e847722fca89e41b7d872#code
  proxy_of: '0x8874c40ff360363b421e847722fca89e41b7d872'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell BFO holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: if (block.timestamp > deadline) {
  says: permit's only guards are the deadline and the nonce in the signed hash
  for:
  - what
- id: approve
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x8874c40ff360363b421e847722fca89e41b7d872'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x8874c40ff360363b421e847722fca89e41b7d872'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: paused
  call: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
- id: supply
  call: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 BFO (18 decimals) exist at the block
  for:
  - evidence-3
- id: team
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: src/BfoV2.sol
  line: 14
  has: security@blofero.com
  says: the verified source names Blofero's security contact
  for:
  - project
- id: admin-role
  call: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4819591eb862c6e55d3f591b491b70dda49df21c'
  is: true
  says: this account holds the default admin role
  for:
  - notes
- id: admin-eoa
  code: '0x4819591eb862c6e55d3f591b491b70dda49df21c'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: upgrade
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: src/BfoV2.sol
  line: 89
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the default admin role can upgrade the token
  for:
  - notes
- id: escrow-balance
  call: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  is: '100000000000000000000'
  says: the token contract holds 100 BFO of its own token
  for:
  - notes
- id: escrow-pot
  call: '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  fn: playerStack(uint256,address)(uint256)
  args:
  - '222333059170492171635688952002637015407'
  - '0x361ea3bd52aa8be02998e162464591a63ca69184'
  is: '100000000000000000000'
  says: those 100 BFO are one player's stack at one table
  for:
  - notes
- id: cashout
  source: '0x8874c40ff360363b421e847722fca89e41b7d872'
  file: src/BfoV4.sol
  lines:
  - 56
  - 62
  has: _transfer(address(this), msg.sender, amount);
  says: cashOut pays a player's own stack back on a direct call
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc595299c6aace4cb0b473adcf8813d5d7922ed48'
  is: '0'
  says: the token contract holds no ETH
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
- who: r-c595299c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Blofero (BFO) proxy to BloferoV5: permit accepts only the holder''s ECDSA signature, no ERC-1271;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (deadline and
    nonce only; pause does not block _approve). It holds 100 BFO (unpriced) of one player''s buy-in, which cashOut
    returns without a signature. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:49-72) needs ECDSA to recover the owner, no 1271 selector; approve (ERC20Upgradeable.sol:150-154) is the direct twin; pause gates only _update"
  claims: "a09655610eed466c2ec1d0b76c386f5ca7d029ad36cc6e601baae529081e7afe"
related: []
---

## What happens

The Blofero (BFO) token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers that holder. Permit is open; it checks only a deadline and a nonce. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8874c40ff360363b421e847722fca89e41b7d872#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x8874c40ff360363b421e847722fca89e41b7d872#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xc595299c6aace4cb0b473adcf8813d5d7922ed48#readProxyContract) has 1,000,000,000 BFO in supply and is not paused.

## Reviewer notes

### Mechanism

The proxy delegates to BloferoV5, which inherits OpenZeppelin v5 ERC20PermitUpgradeable without overriding permit or approve. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (ecrecover with all remaining gas, ECDSA.sol line 148), reverts unless it equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance. Pause gates only _update (transfers), not approvals; paused() is false at the block. Upgrades need DEFAULT_ADMIN_ROLE (BfoV2.sol line 89), which 0x4819...f21c, an account without code, holds. The proxy holds 100 BFO of its own token, escrowed by joinTable for one player at one table (gamePot and playerStack both 100 BFO); that player withdraws it with cashOut, a direct call with no signature (BfoV4.sol).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 49-72) and the implementation's code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas, no fixed gas amount.
- Ruled out: an unused implementation: this address is the ERC-1967 proxy in use, whose supply and escrow are read here.
- Ruled out: a second signed path: the poker escrow (joinTable, rebuy, cashOut) uses msg.sender; settlement and rake payout are role-gated, with no signature.
- Ruled out: other assets: Etherscan lists one token transfer in (100 BFO), no NFT or ERC-1155; ETH balance 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
