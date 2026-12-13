Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181656;
	b=gPM0b/lvIXzucLTrrGy3lKkr6ubeQVXg8RVL8Suu7SLgnij77cNfQlMK6UZq3p0xv1TE
	 hFXL3ohVoSHx5p8l60pTYaX7FfidRXdGZdpp0oHcMOwcSJpiSQcrUkt0JAE5tK+NuNEP1
	 LZ5vObVGTPPiJeODbYJAuI62N2xsAZBbxD2sosOCeN/sCUTGku3aCMhMH1rKji+egXagP
	 JSbax/C2oPIVzSF8RraN8wO8H69n1ftB5wVaWkP0bOOQFJr/uMaIECatC5dk6fY2XKxb0
	 +bUO0Xz3xBzYQk6ZY+uK7VusOpuRvPvR9AfZk0WfFn17VInRXvtzYEGi9vCooAKEbcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
	b=eFxmQzwRc/mvJODTdWfLXNq4QMy7Mtq9Gk/CIGT0HAPsMX9ZtZiqMtrabJMwtxasTlf8
	 9dcVIbE3JzdwNar2XNVy/jT7JVMWgxYsIYVJMk5pOyE/507sRzliDAJ4LJdrOGUR9PJWV
	 FUnUIJSwmMBqdQk3AxkXQjHplXSUga1kJjisfOLvC2lqeAvp/2tIpS5vBYY/18O0Oi8p8
	 4VKRwDau5qi93SVWRwXSsdMlwfD8uSB1oOgqN/BLg1vMhQDpDrNrzFJUqy9SJrPlZoK5K
	 e6mTBmTRXbSzP0cHeAek480iHoTQFXLHpknW7ukfdPsy1+c0067TS5CL2n+frEJWmcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YE/EjGo/";
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943A9606A331
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943A9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YE/EjGo/
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso1215007a91.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797181656; x=1797786456; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=YE/EjGo/VSTXUArXHUwrlbObYzU13pyShnENdoXY0yRSZqDaiiB9vRHw9oVXCEcdSX
         opI2QyM6w8M9MF4MehcF4GayqUnGSo7IGOOE48gTTe6xIr5jSnnDtyXUP1nSgJs0ayL8
         R3UuZAZ3Lu9hQYgAtFQoBcoSdpPFocMsSWYU89ri504PJv7V8NZz5JI5QPnHE+6H/Eo3
         e446oq+o3mSiWgolPcShR+aKM+dkgVosEAk+aYorXhrX6Csvfil2qKYRoVs54Jb3STGJ
         xBiFoMTya3KPXD4CR8f0Oh1AQM/vk/XZSzpkCurhHbidxYoFk2uiy1oZxtD+ixO6VH0M
         Gd8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797181656; x=1797786456;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XgoWT1z5V1nIGuEyJutQza+2rAqr3tmTWHErV28iMvg=;
        b=iUEy/0Oo78hEfS9D797/OSo8+s9iIs/P/LGDVod6wgJS5xirrk2waSBeXHZIzBDyhS
         rkAYFn1iFGl7dbphWoSV21L3n69U4r4sKHWycMCkBLP7344yNbJxiuehunEo5oRLNgSW
         JNIdnW2jd/+koALoaddTY/tkmqBXx2H7qdBc/lisw0g9u/rqVg3xQwPAhFF4+RjaRuig
         W+VW2kst+AESGRQduHvAybJddY+3DliG59oTLmJ4Fm04Yqnlva7gj0qodJqeoFOux6of
         9LpC5fuiqV0EXVuTTmAqyiUBu8JsRcUybOVtLnbOQ2slj1PWb3/Wc4pI21li+Tj/SIDi
         FFiA==
X-Forwarded-Encrypted: i=1; AL+hErHSeNKqucKTN+eATrCGsCvBTMUOsmR5NkWNKXiFe2zVPT3seQZ/CgSE9tF1RgAimiDKlOYP9dotGbOH6QJdrRQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGY6/1hf4QKRclQ8l12jnuzLvsFWmEX31pveg6byYU1i+a1tCgO
	+p/tqK1q1q2p5BBR5CpwEWCHABEQdKiP4GS/jCSmF8OYA1Fz3UC/YviP
X-Gm-Gg: AZFdTZdvMd6spAApduYQlrFHiy0f8Fd85o25DT5Ruq5uL+IZxnmPhS9QVCdAYAY9Y8d
	GBt1zc0rmK+jEEaQVW5gU/T5VqcLU0VnVKkXWxsK3P+mDojpwm+8maoMiToZ44btP2pteHzN7eI
	BZi6alYsHIOtPqqkBt5KkxNKgdaWCimBV8L1sF+g8EYVsuMl/FJGteyfpYOBtyyuzHs3mM0RgCC
	81Pst3s7wGcbv/QTEyWuNMgRhMrionwDn+g3P9vzgQrNfir8H2niO98IszTYHQ8PK1q/grDos4a
	aSNH2mWpdKkBM99+lfG+/gH5BvTOmMrqeiMd+YLS5+GasmdpT0xwnsKryj9FiuRSnMMJkfAm6bT
	sOFPQGm2tXjrCtgfsK6Bbd+vAREkG79N6PPGBOohL7XTxmWqI490vDAvmU1YyYt3LqSaJPkB8tz
	vHdEhYxTTUNHCXrHwLgkDLMEpiirnnAcjiknUbuKeWgG6eKrBj3ZbFr9a8Z+NU5kNllPcZ6Q+Za
	w0wnUBCHzYhuOQn1N0OOeGi64pJaEDUN1YisbVxHxstJSnQwuh1IlkpcZ90Y2DkLBDJnTsjYS3E
	G3xy/YhEgzIteRq9v3W0aIq+4QqaonjlIdFj9Dk1d0oNQrtrQegLznyVvYSeS2bKNYeml7MwjD0
	+PU/jRuU/DEpvTzSpVz8GuQTBFHHxTEKNrxb66ohfokhkbzMLlVHn2AKH/f48xys=
X-Received: by 2002:a17:90a:c884:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b8e9ff3ec2mr2566709a91.30.1797181655848;
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm12721784a91.17.2026.12.13.09.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:07:35 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] mm/hugetlb: fix subpool accounting of unbacked
 charges
Date: Mon, 14 Dec 2026 04:05:18 +1100
Message-Id: <20261214-mm-hugetlb-subpool-pending-v3-0-a44500af0852@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Myw7CIBBFf6WZtRMtKo3+SuOCxxQw5RFojUnTf
 xd05/LcnHs2KJQdFbh3G2R6ueJiqHA+dKCsCIbQ6crAToz3rL+g92hXQ8sssawyxThjoqBdMDj
 oiQ/6qvlNSKiBlGly7298fPy4Xp6kllZshhSFUGYRlG2T98f/djNg3z+Qxe2EqAAAAA==
X-Change-ID: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab
To: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Ackerley Tng <ackerleytng@google.com>, Zhao Li <enderaoelyther@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Wupeng Ma <mawupeng1@huawei.com>, Lance Yang <lance.yang@linux.dev>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

Hi Andrew, Muchun, Oscar,

On hugetlbfs mounts with size=, hugepage_subpool_get_pages() charges the
subpool before the caller has global backing. Patch 1 keeps that charge
out of the min_size= accounting until backing is obtained, so a failed
reservation that overlaps a release on the same mount no longer leaves
the subpool short of its minimum. Patch 2 drops the charge when
alloc_hugetlb_folio() fails instead of leaking it.

v3 adds patch 2 for the pre-existing alloc_hugetlb_folio() failure leak
that Sashiko pointed out on v2 [1]. With patch 1 alone, a mount with
min_size= keeps its minimum while mounted, but the leaked charge still
prevents the subpool from being freed at unmount, so the minimum stays
in HugePages_Rsvd. Patch 1 has the same code as v2 and now carries
Jose's Reviewed-by.

This series depends on 92328f692775 ("mm/hugetlb: serialize subpool
release with folio reserve restoration") in the mm tree, so please don't
backport it to stable without that commit.

Tests passed in x86_64 QEMU with KASAN, PROVE_LOCKING, DEBUG_VM and
DEBUG_ATOMIC_SLEEP.

[1] https://lore.kernel.org/linux-mm/sashiko-outbox-266563@kernel.org/

v2:
https://lore.kernel.org/linux-mm/20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com/

Thanks,
Aveline Noir

---
Aveline Noir (2):
      mm/hugetlb: exclude pending charges from the subpool minimum
      mm/hugetlb: fix subpool usage leak on alloc_hugetlb_folio() failure

 fs/hugetlbfs/inode.c    |  3 +-
 include/linux/hugetlb.h |  1 +
 mm/hugetlb.c            | 92 ++++++++++++++++++++++++++++++++++++++++++-------
 3 files changed, 83 insertions(+), 13 deletions(-)

base-commit: 596355856fa1c93be4a1f962f1a51e8de3b2f4be
change-id: 20261214-mm-hugetlb-subpool-pending-7df67d5d69ab

