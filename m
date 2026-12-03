Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302499;
	b=w0+QT5fp3yNwWxEek2OLc1gT6S4e5ZPDGFOqWRUd2orlg5gOZ1yEZ9w3ft7/cCgGREVO
	 bG3XwPASVzaplehMXdppDpHl18zKhGnwQ5wbkSDffnIwc4xk1j9OEtJBclYmqvQFR4Qny
	 AASUUKZwUfIkfyT/Wp1ZK5xK+hqtBI40zkJBrUzN56bL4BBlwmgZwXmGBMEkmo9FxOL78
	 PwjU467maZdhyQkh26Kfsq1bFR9owHqsattU74dpmD0fKGb/V5Pzmlf8FJgCbVS/GDz7b
	 NvZLhSMxYDeRhYNo2eo4ZOua3hhF7CLZBFxdDJmz2O6eWZ0aR8elpT1PF2fapkVoF3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
	b=hu3hWkQTnT0KV7gv3QnhbKwpIlpUZs3+j513xb2WpU7oS1YPh7aijVetTK+jDQYf2zey
	 NvD61E3Lc4nxy8ME5ImVI4orYAl94DBJr0eoRMUDZmQPwhF4e6NTOme6jn8MQfYVMrbQf
	 8FJIt0hqb0F5E7hJkimQWfokhe2Gp9cpJSoWXqpYssE6FgheGCehklpQjP4TjZHMrMzSZ
	 /p1RXTUCm1H3az8pAIBUSuNChs1ipobv+3VPU8puHls57g7HMqnni/h8k1p6izeygQiwC
	 4qZhbzGWTDgR4PuXneFELZ0I+vAddZo+0XC1S7noDexiv9/S6/NZkAbyORLjJOz1S+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1EosLyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C44C606A330
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 12:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C44C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1EosLyk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so8294297f8f.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302497; cv=none;
        d=google.com; s=arc-20260327;
        b=AA5LtkAAFO384WGWT0JX4ezlliRscuVBwRRBwubbRCz52FZXylBhNAGuWRRgHeEZgE
         zuLC5r/VXCCUjZehQOcbSLKfYMO6/uhXJSSevFNAlrT/lk0ZSVUuYazTAEFDMawlY642
         V38MIqL7XdTXs3icZI9iGda26OC1IjZfMFCmk77Ao711cZaos3pJkFkCwtfA5vV8JfpF
         0XjkEbHFoYkWOVpCEAnZxEFLR8hAITXZQS+YoaxAvi+kpV/nVa3z3K0LfX8eSvt478/b
         irQPZOGxVuytFGqxhtAGeP5wWZmrlRnGFBGYd0yG75UtFex6hSPtp1W39zd7Nwl9lAi8
         x8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        fh=kWA6RA5LyUciPDbbi+ZSraFPf4shdYV28M+tHDS124E=;
        b=k7vu57ClVrWRLjTFBqlv7ArvBQnO0UuuqiGbe0ifBDXoWRkGK8i5sCeUDo1gAT2Tyx
         dAetCTTUPuECHiR5WmuVt3u3TJ91bwetDT63wFG+CriJk2URWSi/mjVkdRUFQtzZxHaK
         Nw+5ns7nG5awtmWz5GFgV7qb9Fuz0D1z0sC6seywBF7sAeYpMnYiX3KJ5h15OVLsqZwa
         c5EocYwcKA2IzY29uTcwq/ATM6hP/NxJ2/lnCmVcg5S9oErOrFwnZ0G6G5jQ1x7bplba
         YzyhLyyIhpqhvzYVXosipoTv4EJSfJvYA6Wvs3OtK9fqn6Pqf4/KCBAq1v1hK/ve756E
         9XDg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302497; x=1796907297; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=P1EosLykOTJdJ0slfO/55PmxRp0+6XNE2hRe2tcfMrftxi7PWQl053pdu2xLZ7NyjU
         Qi2T4iWhrKFO481JkP0ro6jqjPfEOJ0USRRPPLmr2fOAUq8+bN5Q4eV+yUYDCqNOW4zp
         oFNpminIb2VDotS7dGzg7/99W8LwmdN2N0NaPrQ2gkiZYH6E66DZYz0PH38ghOHde8h7
         YL0Z9nycCubVwpkoH6atmPSqCzrxoIOuI+oFDgQhpTwFcoEPnqKo5YmqmRnoGRSMIjrk
         oGKjmyATPbDw3VqRiX4eBWVsjWXW02h+CnRgA/uUY3+py1r+dal3pL5vUwuxb4LLavwV
         P6eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302497; x=1796907297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=wqhO8+aUpnLxrl/vHhfarwQUXYJMh1j30xUyv6af0cSYOpDP9BzU4jwI3L5UnzhaSC
         47GQsN+yEUrrE5AIxxiqx7+/c9bMLj8a4DlvMSy++Srwm792IZ+U6pRMx/zbwC19JucY
         kVQJjbPs983JH9ftVNJw4K1e/JktE6W61e1TporMBW5P2odfNQ33ZK6D5qPW5jlu9Xjb
         JTQyCoO51Oc8+9Ap/xbuhvZvMGUx41oJ+vEczzoWEyDu6dUPpvlsbN4oehBflBlXVpo6
         8fWefTlmSOexUNZklmq+DbRHayWSEy0v6+5FOBNPxD+/JXP/Xz5ZCm6r/6/hJRKBFVEQ
         4kPg==
X-Gm-Message-State: APuU4Z9ehCVhE+lVCaM86BcZ6EjtLzCyGjwQTOR7Yt7qpRHCAEPgDj+Z
	sQQyxwwM4pnpNJ1o6nqsIH2h4cSztEC7cWyjq765IhpdX3VnX+3GkJXaF74iQDivGH4GWTlVlWr
	OfkFiUUO9OS9r5NNytyRCdgSywaO3djw6jQTz
X-Gm-Gg: AZFdTZfgf/NKztoxxbsAee1KGCdC0pJrbzIaq9JkfHqc4d21eSOd3UW6ufRDR8+kYGY
	9vCk92jdPlCP7XZegszABTGbK6ohg8GH45fZmWm446E2abHHNChhvsSaQHjaFLNCiYnEjynI5Pm
	rdtDQ5/Q73uMOJk+X49TubNfGIJFxs2VK3ni1gnja8tFIcZAkfHgdBrUN1gl+fXyCpUJFuAUtWg
	nfhFitUWCKo8HsKFoxPDRqmyT8y3aEgvQDo9efl3lB1P06qj0IO+A0ykAJlsvITcYML4VOZstO7
	KBUVFXMJ4oYJQTwK5Sjd4FW8VO7RQ8s9ltEKe8tzNkxMoh/xjDrRaMHbqksuQx0yvY0++N0+q7b
	efV+OCtT78VxJOelXxb26XuFkV6LvLxzOLeGyXQ==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id
 ffacd0b85a97d-4b455f3ae70mr82871478f8f.54.1796302497373; Thu, 03 Dec 2026
 04:54:57 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
 <20261202091212.363755-3-jiangwenxiaomi@gmail.com> <sashiko-outbox-247456@kernel.org>
In-Reply-To: <sashiko-outbox-247456@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 20:54:45 +0800
X-Gm-Features: Aa3M54rakUljxorJ6yQT1Oyx-igYylgZ1oIsYR6rOOL65jA_9_u-eSpiBN-1Ytk
Message-ID: <CAHKocdHKmBkypsMW-D72YhZ7pdQTb6ZS8s0UbxicPUwarb7qXg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 3 Dec 2026 at 17:26, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] kho: missing VM_HAS_HUGE_VMAP and page_order in
>   kho_restore_vmalloc()
> --
>
> commit d2fc3c17bc7bc213d515a16185a8e014dcf7b7c0
> Author: Wen Jiang <jiangwen6@xiaomi.com>
>
> mm/vmalloc: add VM_HAS_HUGE_VMAP
>
> This commit introduces the VM_HAS_HUGE_VMAP flag to indicate that at leas=
t
> part of a vmalloc area has huge page table mappings, and updates
> is_vm_area_hugepages(), vrealloc(), and KHO to use it.
>
> > diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kex=
ec_handover.c
> > index 42c6609a1766a..c2d5823b498a3 100644
> > --- a/kernel/liveupdate/kexec_handover.c
> > +++ b/kernel/liveupdate/kexec_handover.c
> > @@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsi=
gned long nr_pages)
> >  EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
> >
> >  /* vmalloc flags KHO supports */
> > -#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP)
> > +#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP | =
\
> > +                                      VM_HAS_HUGE_VMAP)
> >
> >  /* KHO internal flags for vmalloc preservations */
> >  #define KHO_VMALLOC_ALLOC    0x0001
>
> [Severity: Medium]
> Should kho_restore_vmalloc() also set VM_HAS_HUGE_VMAP and area->page_ord=
er
> when restoring an area with order > 0?
>
> kho_restore_vmalloc() maps the restored range with vmap_pages_range(...,
> PAGE_SHIFT + order), creating huge page table entries when order > 0, but
> never sets VM_HAS_HUGE_VMAP in area->flags or restores area->page_order.
> After restore, is_vm_area_hugepages() returns false and shrinking the are=
a
> with vrealloc() attempts to unmap tail base pages inside a huge mapping,
> triggering a warning in the vunmap path and clearing the entire huge entr=
y.
>

Sashiko raised the same point on my local run before I posted, and I
left it alone on purpose.

As the comment says, kho_restore_vmalloc() recreates an area from
memory preserved by kho_preserve_vmalloc(), and maps it with the order
recorded there, which is the page_order of the original area:

  kho_preserve_vmalloc(ptr, preservation)
    preservation->order =3D get_vm_area_page_order(vm)

  kho_restore_vmalloc(preservation)
    shift =3D PAGE_SHIFT + preservation->order
    vmap_pages_range(addr, addr + size, PAGE_KERNEL, pages, shift)

So block mappings only appear if the previous kernel preserved a huge
area. None of the in-tree users does:

  memfd_luo_preserve()
    memfd_luo_preserve_folios()
      vcalloc()
        __vmalloc_array_noprof()
          __vmalloc_noprof()
            __vmalloc_node_noprof()
              __vmalloc_node_range_noprof(..., vm_flags =3D 0, ...)
      kho_preserve_vmalloc(folios_ser, &ser->folios)

  kho_test_preserve_data()
    vmalloc_array()
      __vmalloc_array_noprof()
        ... same path, vm_flags =3D 0
    kho_preserve_vmalloc(folios_info, ...)

Without VM_ALLOW_HUGE_VMAP the area is mapped at PAGE_SHIFT and
page_order stays 0, so preservation->order is 0 and the restored area
is mapped with PTEs only, which is what page_order 0 without
VM_HAS_HUGE_VMAP describes.

> Exposing and calling set_vm_area_page_order(area, order) in
> kho_restore_vmalloc() would restore both fields.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091212.36=
3755-1-jiangwenxiaomi@gmail.com?part=3D2
