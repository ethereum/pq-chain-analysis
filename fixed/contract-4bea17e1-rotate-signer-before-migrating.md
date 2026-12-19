---
id: contract-4bea17e1-rotate-signer-before-migrating
format: 2
title: Vault's second-factor key must not move to real code while it is on
status: candidate
severity: INFORMATIONAL
justification: Works until the stored second-factor key moves to real code; its security agent can turn that factor
  off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  code: bytecode
  code_url: https://etherscan.io/address/0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b#code
  proxy_of: '0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 69
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the second-factor key's account takes real code, have the security agent turn the second factor off
  or reset it.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  has: '600454'
  says: the proxy loads slot 4 and delegate-calls it
  for:
  - proxy_of
- id: impl
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: '0x4'
  is: '0x000000000000000000000000bea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  says: slot 4 holds the implementation
  for:
  - proxy_of
  - upgradeable
- id: owner
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: '0x0'
  is: '0x000000000000000000000000ed95086d514abd463c573485966be36721a2483b'
  says: slot 0 holds the vault owner
  for:
  - whose
- id: slot2
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: '0x2'
  is: '0x000000000000000000000001efd7332c6e895ebf9c8c96a95338fde0c361caeb'
  says: slot 2 holds the second-factor key with the 2FA flag set
  for:
  - action
  - justification
  - what
- id: key
  code: '0xefd7332c6e895ebf9c8c96a95338fde0c361caeb'
  is: empty
  says: the second-factor key has no code today
  for:
  - what
- id: ownerfn
  bytecode: '0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  has: 43616c6c6572206d757374206265207661756c74206f776e6572
  says: the code requires the vault owner as caller
  for:
  - evidence-1
  - what
  - whose
- id: sig
  bytecode: '0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  has: 496e76616c6964207369676e6174757265
  says: the code rejects a signature that does not recover the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code uses ECDSA recovery
  for:
  - evidence-1
- id: upg
  selector: '0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f'
  fn: updateImplementation(address)
  says: the code can be replaced by an upgrade
  for:
  - upgradeable
- id: agent
  storage: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  slot: '0x1'
  is: '0x000000000000000000000000bb38639312ff30444afd18688c810e65812cc873'
  says: slot 1 holds the SecurityAgent
  for:
  - action
  - justification
  - what
- id: agent-disable
  call: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  data: '0x02deaf8f'
  from: '0xbb38639312ff30444afd18688c810e65812cc873'
  is: 0x
  says: the SecurityAgent can call the second-factor-off function at the block
  for:
  - action
  - justification
  - what
- id: other-disable
  call: '0x4bea17e1ebde0a304773f1e6fba572d80a8f1e2b'
  data: '0x02deaf8f'
  reverts_with: Caller must be SecurityAgent
  says: only the SecurityAgent can
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bea17e1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2, title, justification: ''no function replaces the key, only an upgrade'' is wrong; the
    vault''s SecurityAgent (slot 1) can disable 2FA (selector 0x02deaf8f) without any upgrade; action is empty:
    it should say to have the SecurityAgent disable or reset 2FA before the key moves to code (the card was edited
    after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified vault (proxy of 0xbea0f063 through slot 4): the owner''s calls also need an ECDSA signature
    from a stored second-factor key (slot 2, 0xefd7332c, plain). The refuter showed the key is not upgrade-only:
    the vault''s security agent (slot 1, 0xbb386393) can turn the second factor off (0x02deaf8f succeeds from it
    and reverts ''Caller must be SecurityAgent'' for others). Moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17; the reader corrected the title, justification, What happens and the action (turn the second
    factor off or reset it first), with those checks. Whether the owner then acts without the key stays a question,
    so it is a candidate. Holds 0.025 ETH.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot2 holds a codeless ECDSA second-factor key that the owner-only execute path must recover; the agent-disable/other-disable calls show only the SecurityAgent can turn it off"
  claims: "e7128869a60d82e91758acb4655267ffd36e38dc00535dcee65fd044c29eb7b2"
related: []
---

## What happens

This vault runs its owner's calls only when the owner sends them and a stored second-factor key signs them with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The vault's security agent can turn the second factor off with no upgrade.

## Evidence

- The [vault's code](https://etherscan.io/address/0xbea0f0631dd5b088fbed6dfc87b1b04b604cef4f#code) checks the owner as sender, then an ECDSA signature against a stored key.

## Reviewer notes

### Mechanism

The 209-byte proxy delegate-calls the address in its slot 4 (0xbea0f063...). Read from a decompile of the unverified implementation: the execute function (selector 0x6e39c508) requires msg.sender == slot 0 (owner, an EOA), requires the vault not marked compromised, recovers an ECDSA signature over the batch and requires it to equal the address in the low 160 bits of slot 2 ('Invalid signature'), and checks a nonce in slot 3. Slot 2 holds 0xefd7332c..., an account with no code and nonce 0, and the 2FA flag bit set. No function writes the slot 2 address; updateImplementation (self-call only, 2FA enabled) replaces the code, and a self-call goes through execute, which needs the key's signature. A SecurityAgent (slot 1, a contract) can enable 2FA, mark the vault compromised and call 0x02deaf8f, which clears the 2FA flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: no 0x1626ba7e or 0x20c13b0b selector in the implementation (only interface ids in supportsInterface).
- Ruled out: nobody called the vault in the 90 days to the block; it holds about 69 USD.

### Questions

- Once the security agent turns the second factor off (0x02deaf8f), can the owner act without the key? The decompile does not settle that branch.
- Who holds the second-factor key 0xefd7332c6e895ebf9c8c96a95338fde0c361caeb, and who controls the security agent 0xbb38639312ff30444afd18688c810e65812cc873?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
