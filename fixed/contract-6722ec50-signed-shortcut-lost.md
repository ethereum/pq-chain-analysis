---
id: contract-6722ec50-signed-shortcut-lost
format: 2
title: PRV token holders lose signed permits and burns if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve, delegate and burn still work by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  code: bytecode
  code_url: https://etherscan.io/address/0x6722ec501be09fb221bcc8a46f9660868d0a6c63#code
  proxy_of: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  copies: 1
  upgradeable: 'yes'
  admin: '0x037ac7fffc1c52cf6351e33a77edbdd14ce35040'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve, delegate and burn by direct call, or finish signed requests, before a holder's account takes
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bb08b522ee16203e4fb3220afe42e3a1c1273755'
  says: the proxy runs the implementation at 0xbb08...3755
  for:
  - evidence-1
  - what
- id: name
  call: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  fn: name()(string)
  is: Incognito
  says: the token's name is Incognito
  for:
  - what
- id: symbol
  call: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  fn: symbol()(string)
  is: PRV
  says: the token's symbol is PRV
  for:
  - what
- id: supply
  call: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  fn: totalSupply()(uint256)
  is: '189485865239'
  says: 189,485,865,239 units are in supply
  for:
  - evidence-2
- id: decimals
  call: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  fn: decimals()(uint8)
  is: '9'
  says: the token has 9 decimals, so the supply is 189.49 PRV
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  is: '0'
  says: the token holds no ETH
  for:
  - evidence-2
- id: recover
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA routine calls precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: permit-str
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'permit rejects a signature that does not recover the owner (''ERC20Permit: invalid signature'')'
  for:
  - evidence-2
  - justification
  - what
- id: dbs-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: votes-nonce
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: 'delegateBySig checks the recovered signer''s own nonce (''ERC20Votes: invalid nonce'')'
  for:
  - justification
  - what
- id: bbs-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: burnBySign(string,uint256,bytes,uint8,bytes32,bytes32)
  says: the code has burnBySign
  for:
  - evidence-1
  - what
- id: burn-by-sign
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 60006112e682878787611dee565b600083815261013060205260409020805460ff19166001179055905061130c818a611d88565b7f2d4b597935f3cd67fb2eebf1db4debc934cee5c7baa7153f980fdbeb2e74084e
  says: burnBySign recovers the signer (0x1dee), marks the sign data used, burns from the signer (0x1d88) and emits
    Deposit
  for:
  - evidence-1
  - justification
  - what
- id: burn-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: burn(string,uint256)
  says: the code has a direct burn
  for:
  - action
  - evidence-1
  - what
- id: burn-direct
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 5b6000610c7a3383611d88565b7f2d4b597935f3cd67fb2eebf1db4debc934cee5c7baa7153f980fdbeb2e74084e
  says: burn burns from the caller (CALLER into 0x1d88) and emits the same Deposit event
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - justification
  - what
- id: delegate-sel
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - justification
  - what
- id: redeposit
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 45524332303a20696e76616c69642072654465706f7369742076616c7565
  says: 'burnBySignUnShieldTx rejects a record with no amount (''ERC20: invalid reDeposit value'')'
  for:
  - notes
- id: no1271
  selector: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - notes
- id: verifier
  storage: '0x6722ec501be09fb221bcc8a46f9660868d0a6c63'
  slot: '0x62135fc083646fdb4e1a9d700e351b886a4a5a39da980650269edd1ade91ffd2'
  is: '0x000000000000000000000000fab5ab70500d1fab1e736829b4bf85e8bac5fff2'
  says: mint asks the contract at 0xfab5...fff2 whether an instruction is approved
  for:
  - notes
- id: verifier-call
  bytecode: '0xbb08b522ee16203e4fb3220afe42e3a1c1273755'
  has: 63f65d2116
  says: mint calls instructionApproved on that contract
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6722ec50, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Incognito PRV token proxy (unverified logic 0xbb08…3755): permit, delegateBySig and the signed burns
    recover the holder, not a stored key, and each has a direct twin (approve, delegate, burn). Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL (PQ-19), a candidate on bytecode evidence. The refuter agrees; it notes
    burnBySignUnShieldTx has no exact twin, though a holder can burn the same amount to the same Incognito address
    directly. The bridge committee check in mint goes to 0xfab5ab70, which has no row yet.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the holder recovery in permit, delegateBySig and the signed burns, and the direct approve, delegate and burn selectors and calls. PQ-19 at INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "940415824d47767718a88a1ab4d0510c5601a2ca74b1c31f24087cb832a5030b"
related: []
---

## What happens

This PRV token lets a holder approve, delegate votes or burn tokens by an ECDSA signature that must recover the holder. If the holder's account takes real code, these signed forms stop; an EIP-7702 delegation still works, and approve, delegate and burn work by direct call.

## Evidence

- [burnBySign](https://etherscan.io/address/0xbb08b522ee16203e4fb3220afe42e3a1c1273755#code) burns from the address ECDSA recovers; burn burns from the caller and emits the same event.
- [The token](https://etherscan.io/address/0x6722ec501be09fb221bcc8a46f9660868d0a6c63) has 189.49 PRV in supply and holds no ETH; its permit accepts only the owner's own signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose implementation 0xbb08...3755 is unverified (13,434 bytes): an OpenZeppelin-style upgradeable ERC20 with ERC20Permit and ERC20Votes plus Incognito bridge functions, judged from the disassembly and a local decompilation. One ECDSA routine (OZ tryRecover at 0x248a, reached through 0x1dee) calls precompile 1 with all gas and reverts on a zero result. It is used at four sites: permit (signer must equal the owner, 'ERC20Permit: invalid signature'), delegateBySig (the signer's nonce is used and the signer delegates), burnBySign (marks the sign data used in mapping slot 0x130, then _burn(signer, amount) at 0x1d88 and emits Deposit(address,string,uint256), topic 0x2d4b...084e) and burnBySignUnShieldTx (marks the data used, loads a record keyed by the signer and a tx id from mapping slot 0x131, reverts 'ERC20: invalid reDeposit value' if its amount is zero, then burns it from the signer). burn(string,uint256) at 0x0c6e calls _burn(msg.sender, amount) and emits the same Deposit event. approve and delegate are the standard direct calls. mint verifies no signature itself: it staticcalls instructionApproved on the address in slot 0x62135fc0...ffd2, which holds 0xfab5ab70500d1fab1e736829b4bf85e8bac5fff2 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old issue (a stored signer replaceable only by an upgrade): none of the four recoveries compares the signer with a stored key; each takes it as the owner, delegator or burner itself.
- Ruled out: the bridge committee as a key of this contract: mint hands the committee signatures to instructionApproved on 0xfab5...fff2, which keeps and checks the committee itself; any card for that committee belongs to that contract.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (GAS before STATICCALL); the dossier has no replay for this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature selector.
- Ruled out: an unused address: initialized (name Incognito, symbol PRV) with 189.49 PRV in supply; the implementation behind it is a separate row.

### Questions

- burnBySignUnShieldTx re-deposits a withdrawal recorded for the signer and has no direct counterpart among the selectors found; a holder whose account takes real code could still burn the amount with burn(string,uint256), but whether Incognito treats that as the same re-deposit is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
