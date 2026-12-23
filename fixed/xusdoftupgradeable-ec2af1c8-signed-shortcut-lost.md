---
id: xusdoftupgradeable-ec2af1c8-signed-shortcut-lost
format: 2
title: MegaUSD holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval stops for a holder who moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'
  name: xUSDOFTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x61e6eb7f9e36d27db1da7df55b898122b9145de2#code
  proxy_of: '0x61e6eb7f9e36d27db1da7df55b898122b9145de2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbcfc599bcf30063b5d371a95af7b17c07b95c178'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code, instead
  of permit.
evidence_level: source
checks:
- id: permit
  source: '0x61e6eb7f9e36d27db1da7df55b898122b9145de2'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the holder and then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x61e6eb7f9e36d27db1da7df55b898122b9145de2'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name
  call: '0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'
  fn: symbol()(string)
  args: []
  is: USDm
  says: the token at this address is USDm
  for:
  - what
- id: tokname
  call: '0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'
  fn: name()(string)
  args: []
  is: MegaUSD
  says: the token at this address is named MegaUSD
  for:
  - what
- id: supply
  call: '0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'
  fn: totalSupply()(uint256)
  args: []
  is: '32498019952108600000000'
  says: the token has 32,498 units (18 decimals) held by its holders at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ec2af1c8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MegaUSD: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL (was
    LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation's permit recovers with ECDSA and requires the holder, no ERC-1271 selector, approve is direct; 32,498 USDm in supply"
  claims: "9dd35c898b99fb97d00af725760422d69818dcd7a063427e76fbfe7fcba65456"
related: []
---

## What happens

MegaUSD (USDm) is a token with 32,498 units in circulation that accepts permit, an approval signed with ECDSA by the holder. A holder whose account takes real code can no longer sign permits; a direct approve call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x61e6eb7f9e36d27db1da7df55b898122b9145de2#code) recovers the signer with ECDSA and requires it to equal the holder; it asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0x61e6eb7f9e36d27db1da7df55b898122b9145de2#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is xUSDOFTUpgradeable, a LayerZero OFT token with OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable lines 47-70) builds the EIP-712 digest, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then sets the allowance. Under EIP-8151 the recovery fails for a holder whose account has real code, so permit reverts for that holder. approve (ERC20Upgradeable lines 143-147) sets the allowance of msg.sender directly. The proxy is upgradeable (UUPS, _authorizeUpgrade is onlyOwner); the owner at the block is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none; lines 60-69 compare the recovered address with owner only.
- Ruled out: another signature path: no other ecrecover or ECDSA.recover call in the implementation's verified source; LayerZero messages are authenticated by the endpoint, not by a signature here.
- Ruled out: an unused address: the proxy is initialized and has a supply of 32,498 USDm at the block.
- Ruled out: something that breaks with nobody migrating: permit forwards all gas to the recovery through OpenZeppelin ECDSA, so no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
