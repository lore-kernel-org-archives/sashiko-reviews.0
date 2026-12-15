Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329690;
	b=epBeKwYxAqNAIR0zU1djiFG4VtYsOs323aEGdWOzj3a1lkstF2QUVDh4xaSzq/tS35h9
	 MOL2El2KidkwRXM8g7MgYuAi1ZzqryUrS6Dtpkt54NgeKsBOGwymXNTrT1WInXGel7yaK
	 J1WmRnymJjK6GUCUQ3E9bsnW5jDWRlQf9fzLMWVHx0oDwOjjv8YbFZ8lNRteW9/rD/EV8
	 jEdXXZsolbmgGquxycX5uM4tfAqy5t36yJqA2AHYTbujYaedyi3useHL2xcNGwleYdHl0
	 C0EZ+qntkD4JI8q2wo7goHR6gnra/TGpF2OUcDL+95cWt/MR/7D6DVnQ9Kl/7APNdzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
	b=H0u/J9hsUqy6ShQLTYhfdzw934i3Vh1QqVzH3pUYKrdljVulA75kSflbjB46J1n6biwA
	 QYa4RVGR1+PmvsZGSGQmY6/4x/3lFJFQDEsm3ybvXIgUYaIJuWVY86mYu52K2UchWNSQe
	 IfmVbk0FgLumFeSH6iA4kn0NvB1V5wZQQF3athCp8UVriiuqxZPM26ExyCjoPM/j8t0NV
	 CR6oOV6ouKdsVRVJcL0VH4wS7/m0jE+eCh448uIz/8xInU1m2MotfkefnR2v42iN/vibS
	 kk8qkSUZ/4qU7e8iaUaDt4lSmrj9DMBG34wvjlZW69xqrizeUL2WtU1EZDBOJav78BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUQJWEHU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA23606A33B
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 10:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA23606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUQJWEHU
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b360828905so5149767b3.2
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 02:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329689; cv=none;
        d=google.com; s=arc-20260327;
        b=bBDmJp6L+yiKcK8aXKKB4/7H70xfhdYR/hRSoGR5izbDXCOBJjQiMcveStXx+xT1uL
         vD5g44AUnf55A3E8o3iYe4vnc+nfrDVEd57of6GgW6dJ1mtS9HEtTVeL2ZNiHbRGJu16
         iREYjC5qfvYk4bho4ne6QyMYCscU5wnqPBl2zyMpUPqHZno/EXlREHaJ9KoesQ1HYKGt
         I24IKX3ApGvsgv63O0rYuj9YuLhLCPCKelcp6uwOf4cMl6sdIpX1VzeWac06uqunif3G
         liWBBL2Zj4C8LqSO2NKxkerhxfwv4FMgBNO4QkTTJ6XaiQ4THKEzHcIiBXdh4isZ+U4B
         ysLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        fh=MdFYD5YuG1iaRgxvL37aWntcQDxBJ7QWngs0hTTG3uc=;
        b=bKjbnCcUQlTP0X7qPVhxBvz6Ft6YYQ7sf0aksZtlOB6UaiXNL4ce0h6YqsXD8+Uvnm
         Z0PIzpKhDzYF1JkdT9q0xahjVCdbqw7FAykroxrl6Kv4KIY0hGreVTtCdcoV5Zv9+vl7
         5N2ZPROowE20Pq42KotHshuGjGRLaMEODYmOVUPD2QMTZvTKQhURpZrYi9Rc68zTc0LH
         4+0KO6x7bBhljY3SPAB9QYJdxIY6dtsDsPehJNyJ/9TEgmpnZu7926JVLPtqBBbG1oEg
         ezFvM9kC6Ah2MypEUtv0k9/FnkSRL2AiugT/Nu0vUKWb4rLPG4ENIywOemxICl5nArry
         mxCw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329689; x=1797934489; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=aUQJWEHUbdwbg33QzIYphWFuumAqrxmVBKI0etWx5+Pz+Hv+2ELjDcnaV4jAA5LZia
         5v6E0fk17UYydwT0C5vqA+lRKK6MtPMhxVFceI5A5Mz+vDsln9yDZsazdNEECA9irQ3k
         HQJJp1KadRoJFM4oEqaqSkYruSkVlBKq5XRm7BC7v2kraVUljMp5jblqVNGU4JA0vGtF
         PTGoJ1GXq2QJ1nJCJ1WKbzkQ+RLAr4/h6bqY159Kerd13QZBCKFBXNz7+cs4KTGRtsAb
         k7XvGMvMR88keyzwHe3y6dqab+D6ceaWLnzep/K/mDGBPZwPCyRAElEMXsgzA2aVWPtS
         +08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329689; x=1797934489;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZiFbbRj7dN5Zd+i8GUj1bgVC4ayXqOYfOEYBZblMQpk=;
        b=n7E1aBOqar2cK196NopNNzffbPTkR6UrjMY45niS7K/LN8ZqFXFtEymsiFqnAHi3SJ
         DrtIS5Hfa3IF/f44wZHmvoDL//uRF7cjQd4fzdFKTe00Eft+hvdS+jzzchstsjY4Yf2D
         aJANIqqJNjPYRX0GWZE9kZAJt82YjL6rdWXrcBSxcn2qyTmQxPaEnw7bXuvOSwt42Ea9
         VQkSYTQkbhM1pJrf5J+uEp4O+Xbl2ldpsqnt0wU2cbvG+7X+3ZOtRwWEP8YR2w2Fbi3r
         tYIq75BKAQtolUhZ1DHoy3cjRJfM/rfP6Lpo8rRdhEjDe+kVrZooiTqkuL+VqtGBHZ3W
         exIg==
X-Gm-Message-State: AB4q+uEcbsCnfVCtEkBUZmqGo+Rt+hvFpHEwkFELNjW7Z4oi0Eqycb2T
	8wLOEtPjTdlvXs3JtP6JUJMBxI9uU2XbQe5UKd4eZxQPfuaRihh/m5BRxJYJUwp0ccCTD5QnzWC
	qnJw3gtqM+hcmGBMPxc5UOOWFJ6d+jZipxX54
X-Gm-Gg: AZFdTZf+kDwcuJ2Z4cgNoJcqzdphHZw13ZajaKgfe5zaY0T6cDLRZSIZFaJAAOQGYoA
	aOFR5TrzEpxXWntYRKtDwf0Lt2aV0hhzDHDjudJR3Td201IsvA5oST992+Juyw/aT7c227GRUo6
	9G9fBjX0gwF0vsqVQsDmRZtQfA5b1BqLjGA2H0d+fIf4yzu+Jn/bccQ+9EANKkCT4FfStoHSNB5
	p57Vg5B/l7FuLm5fI1Pett4jLFgBnTmBBa+T45uy5EgQ7rRWV7uyRhWyFM79G3PX+Xdk012jE3b
	A6GlVTthYwrkjPC5Y6gDNvejByh8j6lqJUug+s67LArlbkzN1djW48DHCGQ/arHThKr+ntPDnwi
	0rzd/SF2EXEFjSCPVH/QBCWU2RqTFR9AEJ20/1ZglKk9AMVQwgRVtXTAqFF+QfPVtiGOWBEnVGM
	+30t/16b8ntkolV0X8oG3ysYGeuidw3to9Qh2SAQO7mYRgLhQQmwU5QYaIu/jbqZOoodUrPR3TB
	CVKPh0rcuF89TqQsA3UzJBQAo+j24J3PLqaYewOTw==
X-Received: by 2002:a05:690c:e3e4:b0:8b7:aff9:7e4b with SMTP id
 00721157ae682-8b7aff98425mr1430717b3.78.1797329689704; Tue, 15 Dec 2026
 02:14:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 02:14:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 04:14:21 -0600
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 02:14:20 -0800
In-Reply-To: <sashiko-outbox-269637@kernel.org>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com> <sashiko-outbox-269637@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 15 Dec 2026 02:14:49 -0800
X-Gm-Features: Aa3M54qclsx08o46BoS1PSRVDsS13YR2-EbRS2IA2f7XibLCZVEJ-QYbMlVBw60
Message-ID: <CAKb52USkXjdjzV2_kqOhNj4=1ogUt1nm1U76B3aSxYSxEYxBVg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v5 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Does mt7620_setup() leave priv->ports[port].isolated and
> priv->ports[port].pvid stale across a DSA tree teardown and reprobe?

Thanks. I reset the cached isolation and PVID state during setup.
A full reprobe allocates fresh private data. I also reproduced stale
isolation across bridge leave and join without a reprobe. I split out
a fix to refresh isolation on join and clear it on leave.

> Can taking priv->reg_mutex in mt7620_mib_update() at 50 Hz stall MIB reads
> past the 44 ms CPU-port wraparound window?

The MT7620 counters now use a soft hrtimer and the statistics lock
for MMIO reads, independently of reg_mutex. Polling follows user
links, with a final sample on the last link down. In three successive
3 s windows I saw 0, 150 and 0 callbacks with no link, one link and
no link respectively.

On a WE826-T2 I measured a maximum callback interval of 31.199 ms
during 42 successive FDB dumps of 628 entries each. The CPU port and
frame engine agreed on 240000 frames. The board has two connected
100 Mb/s ports. Longer delays remain possible at higher load.

> Can freeing a VLAN slot without clearing MT7620_VTIM(slot) leave duplicate
> VID entries in hardware?

I now invalidate unused VTIM slots with VID 4095 and publish the VID
after writing the VLAN entry. I checked re-adding VID 200, exhausting
the 15 usable slots and reusing a freed slot for VID 4094.

> Should NET_DSA_MT7530_MMIO also imply MT7620_EPHY alongside
> MEDIATEK_GE_SOC_PHY?

The MMIO switch now implies MEDIATEK_FE_SOC_PHY, the symbol used by
the standalone PHY patch.

Thanks,
Gleb
