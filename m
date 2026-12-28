Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435711;
	b=g2T9unnSYWxNcGU7Lw+IbI4xGoXOxegx0gXo7wEn/ABPLJqmijL6TLmEeb0ABkOfJUZz
	 nynDHol04fsFgTFZCzTtk0gaXn9lO+WMYEGj9tI4eml25YaQiXazn4d3R/U1h7rMUVXKc
	 VVR0ckopuj2Ru777EGgoS9hvwlEIcgaXxTMCQMatDE+jOaoB3aTVNf9YvRq87LoLe407f
	 1P9LLh25Kf5WQXQO/OF6n+HPgfGxp7ORnbz067OZvL4fu50VFlW2YDL50NyfIlqQEPw9v
	 Dk+KAxh5Bk4kpywY30qkn21+IuUjcGbxhG9mRCOFUdC2LIuOfw1MNT3rCtIT5gRhizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
	b=W2+REgU4LuK0zFsrcqo8SqDyb8dIl2V9SVPsPaq99CXrLI3ei3sQCtHKEHKl7S/FuAKM
	 rTRldmwixi1NVwBg3NzTGu7sTRrAmQZPZsGryvpY5n1TSsL9OkkPEPJLtvQaHaKxtx8h5
	 fFe2ima+5XrqIiOOOmpwqIsqpR6WAdzsWX473IP/JD18WlhB48qYUvKKbGg+ZxU0p24gQ
	 VqvUKPV0KjAB7naSgIczzbklMDWdINFNb0t8INNCInUqoQfUK6SfK/knZOvWBP4ef5uh3
	 Xasi4Up1exv9gAWiYs9gH5TPi8IDa0i4nO4gAzqP6LGuqlK+XnucE0Z3d3p4lRI566Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Bf/WqN3S";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F3C606A683
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F3C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bf/WqN3S
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso1632518a91.3
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 21:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798435710; x=1799040510; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
        b=Bf/WqN3SIt8vtut5RXIcsh3fwdVPDEuMzcifd/KjSWxtss7cka6aJQ4TsXMPvwmjSk
         aohNJQqSwLfY6/GQMPaAYWl1k2JisGrGWTczhjfrLvb/PNfweHuh1doDv7QrtSWCcuyj
         UtprDpEZ66SvektcxUTxj4xEPzahYDROKeeJK5PhXrf6Kx4C8j1XU0S7hq/Ik1pOhStC
         9hotxxdZwEcmS1Hs+yNtaNGjF2UEwYEbKQQ0j+vR9s15C0qF3VfjkZ4r23oKXjAU0GOh
         nm7oMltaWjM5oTJ/SfAUbCGyUmA/qGievO4ohNHwAnLlak8zC+MjvEgDI1C8HO/zGuY0
         KpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435710; x=1799040510;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZbdw7r2z7BQdWkN/ZPAU1mgBp0+mismwE57hxZQCFQ=;
        b=KA6K//uFxX+ZYoURgGY/o/d0pgQBKuN0aPXoMP70mrb9iFGiC7+AE6HE31dy1Vv4K6
         V3g0yFFhO2/1C70dmLc9w/c1lZi9HBqvnfoUTktiVinK8h/SA6rDvG5aU8IRAPmGb1G6
         Y9sZcfP0Fj1a0odotN3wGXRxgJwE4KmIXGkMmRe4pC9NoOVqMrRr0xIsvhomslVfuLEr
         K/9h7qmZeCydMTdroaVC00c2Eogl+R09QzKbDHE9FMZoYBv6Sk189LGCBC7dx4BUW7Yv
         Rpq+2HEuhlI0Z3/lSmHjhTlY6lbFaBK8Ny7T+4Ic5ilTV27jBcs49kjTxk4RMw10a338
         bxGw==
X-Gm-Message-State: AB4q+uEarWYcj1JLQ5qz8bCi19UVbhjJtOsM45u/c80QyxOl7s7lENHz
	L9HcueZlAAJQSV7EopOWiiWvaicDSAFxx1wQByE1GwYU04EUeAwuOqeyp0lbZyeVXTpnhwwRJIc
	TL0iN3FJP2VuADRU2qfmgdA==
X-Received: from pjsc15.prod.google.com ([2002:a17:90a:bf0f:b0:3bb:72ee:546])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:574f:b0:3bc:2cf:c48c with SMTP id 98e67ed59e1d1-3bc02cfc5e5mr10782738a91.43.1798435709961;
 Sun, 27 Dec 2026 21:28:29 -0800 (PST)
Date: Mon, 28 Dec 2026 05:28:27 +0000
In-Reply-To: <sashiko-outbox-287993@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com> <sashiko-outbox-287993@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228052827.1171966-1-cchihchien@google.com>
Subject: Re: [PATCH v2 0/9] PCI: Enable 10-Bit Tag support for PCIe Endpoints
 and VFs
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: linux-pci@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 07:31:20AM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 9-patch series:
>
> - Patches 2, 3, 7, and 8: no issues found.
> - Patch 1 ("PCI: Use cached devcap in more places"): 1 potential issue
>   (1 Low)
> - Patch 4 ("PCI: Add helpers for PCIe Tag capabilities and enabl..."): 5
>   potential issues (2 Medium, 3 Low)
> - Patch 5 ("PCI/P2PDMA: Check PCIe Tag compatibility"): 4 potential
>   issues (1 High, 3 Medium)
> - Patch 6 ("PCI: Enable 10-Bit Tag support for PCIe Endpoints"): 4
>   potential issues (3 Medium, 1 Low)
> - Patch 9 ("PCI: pciehp: Clear 10-Bit Tag Requester Enable on re..."): 2
>   potential issues (1 Medium, 1 Low)

Quick triage of the 16 automated items above to save reviewers time:

1. Valid / queued for v3:
   - Patch 5 (1 Medium): Switch the four Tag-mismatch pci_warn() calls
     in pcie_p2pdma_filter_tags() / pci_p2pdma_ats_host_map_type() to
     dev_warn_ratelimited() (reachable via DRM_IOCTL_XE_VM_CREATE).
   - Patch 1 (1 Low): Happy to split the quirk_intel_qat_vf_cap() devcap
     fix out with Fixes: 691392448065 ("PCI: Cache PCIe Device
     Capabilities register") if maintainers prefer.

2. Already raised in the cover letter's Open Questions:
   - Patch 5 (1 High): host_bridge_p2p_tag_cap() intentionally fails
     closed at 8-bit by default (including cpu_supports_p2pdma()); see
     Open Question #1.
   - Patch 5 (1 Medium): p2pdma->map_types eviction on client
     hot-remove; see Open Question #4.

3. Spec / duplicate / narrow reset-race items:
   - Patch 5 (1 Medium): Omitting Switch Port / Root Port 10BitTagComp
     checks in p2pdma.c is intentional per PCIe r7.0 sec 2.2.6.2.1
     (Switch Ports do not need 10-Bit Tag Completer to route 10-bit
     TLPs, and cross-RP routing is gated by host_bridge_p2p_tag_cap()).
   - Patches 4 & 6 (8 items total: 4 on Patch 4, 4 on Patch 6): Repeated
     findings on the pre-existing quirk_no_ext_tags() pci_walk_bus()
     walk over live siblings (saved state, D3cold/reset, DEVCTL locking,
     virtual-bus VFs).  Happy to also sync saved DEVCTL/DEVCTL2 in
     pcie_req_tag_enable() (matching Patch 9) if reviewers want that in
     v3.
   - Patch 4 (1 Low) & Patch 9 (1 Medium, 1 Low): Narrow concurrent
     reset races (s390 VF addition vs. PF reset; Switch Downstream Port
     hot-remove vs. host->reset_root_port()).  Open to guidance if a
     specific synchronization pattern is preferred.

Holding off on v3 until human review feedback comes in.

Thanks,
CC
