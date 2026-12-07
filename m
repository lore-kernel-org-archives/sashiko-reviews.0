Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652572;
	b=18QwkQkc2lEhTh5S0edF66QO274fGf77h1xzM3vTSjfIF72ws6cb7iZywSumRPt6o2HO
	 +Xn9gkOAjcaHI7MZqhyW8e21Y2yuNDm/4/G8ZgMWgS//ubHilsMliom5iJYDDrwRjGQcR
	 rpmOIAtz5e9Fifu0xP1itmFCt2LrLfmT5MQF1nWL31RoLT5+DXbpHYDLfq2ocBYsP9pVE
	 54TJF5bxJ+r3ymipsSZhAYMyCXPa7XR11j2ZNsksXhTUQjUnj8zUdESd8w6z5ShEeqlCb
	 0No+Mhblr2mw5v9Iln6SVp9S1SyHIMVBxDdfKByFdFQPhedZceqxJ4S6aMjFuDVafRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
	b=olrBAw6sFbP17BQmPoeWGPdak+52XcKrtpSTdqqSAy3Fb12c42+U4GRrm6ZJ+L35lTmE
	 iavS2ktqmXaOoYNJpKod1WgCH97v4jQ0AXROBKEThi3q6G+qFuwDf62N/BL19tAcZ0n7G
	 HX+JE+O0vf5lj61Yc9kyI9xJZwg60DhRCLoNY+ve6YvneE3QI+cRbo078Ox4QXQGyMp8N
	 xEkzZehXcfQ8D2GIN//w/XkmMo5O2adzM6ckK2eXWa4vjHVFeUrcjqF1DKN68vD+OOS0z
	 RMV5S2G6WQcurS7FvbS1VY/0I6zwNb1eRFA1vC2BtJ0OX/+b4vwxajhIbos+hEdPung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVzE02b7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190E606A322
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 14:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E190E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVzE02b7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so35828615e9.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 07 Dec 2026 06:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652569; x=1797257369; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
        b=XVzE02b7KlL2GLyZyN2mfYhUwZCxIZnAigGXZdziYS4O4CA85hQkMn0zlUS37xf1oR
         kZYYD7CO+usitIyBmHwsu7T4Qj15unEyGXwgph2H2rX/1z3kBF4pmNz8h1iUzOAtzRhM
         6/l+c++QIH/OLVPS55/zveatZ69HYWt3wbfgCU8hwJ125wlb8UAJCRPy1nGa26/IymzO
         RjOw5g9cF8DaYm52+mykLk4IxjQBvO4/0UH97pocTCTWZdKg93iMyc8h9ya59HYRYYrD
         Oa0PULyNyUqmst3DQFpyZFGTjfevkXb5pjWZQwpYUYYwRfvwPfYDsi3Lb4Qss3fbyQS7
         HyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652569; x=1797257369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9PyW3sd9Vb8Y+uCM6XV0EIP9M7EOqTtN2hIF5lTexw=;
        b=DZJqW54SNPOdSH1qdOE07xDb8vPVHAaiB8M2fj2BFQU+qCNoY3PBUPbzpLUuohwB7W
         zJhRiWCdZ7CEgyMuzpAK1Z9fII8UbaoB00z4eE6+pvvhBCnDlnESTmx5qVTU1Cj43Vzu
         n2pvVoWHdHAxoYOY6UABscvKfm2TmvKVEHujq1ZF7oGCziBU3+ho03ugPyCWTke2KGT3
         VE0LevvC+/Tm/uOffqJT//pnwaUTypcZ2N/5ltq5OvIRlg5IAgQ+73pH7Rx4LSvABFWW
         +0XYJwjwCek6O1kZZt8Lz+SPK6D1y6XR+iXulVzYkqhvtkvnuLseUXbej0IQvomc4ZLa
         EPwA==
X-Forwarded-Encrypted: i=1; AL+hErGacA5pemH6RFY+KAyMriZ1sTrEnPeIU/dIrL6vm44QM3SyyI6xUcbqqrSjjGqh5ESe3BdXyX6nkZNqkmk3IyQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Zsix4WPwTKwUPcN4sFYOOts41A07qZYqwmlkdnoWeTZeXyAgS
	qbRPbHhISJkkLa88Cz7v3Xl0+fM+2xsgj4JQdUOMOIvnYfQv+tFusgdb
X-Gm-Gg: AZFdTZejyesVHNrD+smTOvTKAFbZXFcX/75pDgh9sLv7LwnRZRSJltZ60oEtwapM8fE
	C5CsmmQXmA923Zc+KEoB+H9hgTJE/s2vNvaDd3kxljtydbGnC6vvdjL5Ebd/EEUdTwjm2CbkgMw
	Y6gVkr5Y4cCGomW0JnRaOLpSwvV9qerlYzFeTOnDQcJ2Tna7mSeTHhoFO+ykFUU5MqLMqLReQXg
	MK0lV5UPoRxpwf6xvqkArg9jj+iO6+eKAnvC6dZyHqe6B/Wy05z1mFlRcZfuZTaFbtIJ9KwEMX8
	95NJtikHjDItzXamYWzD2tu1h2Oa71y/dEPHLUy6eu4vq4fDr4ZNKJqkXlYikFSbs+kLzP8Jhel
	Wb0xmv2AO4Xvqxl2CfdnPeugut9j7WBrius0/O2ALBE3DgOu8UsAo70ToOsdZvBA0EM0v9+qiy+
	Jtyc0x6ID/b2GQchm+vYNVjE8f1hxA3TNorXBOodIajMKjPtwSqStvLNJK1xSBnKJfxB9FAcxSr
	dA7IIoy09lnmvasugO1letRRDeS4e5wD0siz8kS9bGn8pcWFsBIwCtLx3lRbAbTTK1831Qno/3T
	YkZ+yMvzhEC3VZFFn+r65cs3s7McjQrot+hO3lGOoUpfIAz3rycgqw==
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr200306485e9.7.1796652568832;
        Mon, 07 Dec 2026 06:09:28 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17068501f8f.6.2026.12.07.06.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:09:28 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
Date: Mon,  7 Dec 2026 17:08:56 +0300
Message-ID: <20261207140858.152531-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
References: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 05:10:48PM +1100, Aveline Noir wrote:
> Only tested in QEMU, with 2+4 cores, with and without SMT.

Tested on an Intel Core i7-14700F (8P+12E, SMT on the P-cores, one
package), kernel 7.3.7-2-cachyos, with coretemp built out of tree.
Base used: 19ed1ea2376a plus "hwmon: (coretemp) Remove unused
for_each_sibling() and name_attr", then this patch on top.

With a background loop reading all temp*_{input,label,crit,
crit_alarm,max} attributes:
- 30 rounds of offlining/onlining one thread of a P-core, then both
  threads of that core (Core 4), then an E-core (Core 32). In the
  first round I checked that "Core 4" stays while one thread is
  online, goes away when both are offline and comes back after
  onlining, and that "Core 32" goes away and comes back.
- 20 rounds of rmmod/insmod.

No warnings in dmesg. The only new taint was the expected unsigned
module flag from the first insmod. A module built from 19ed1ea2376a
alone also passed the same run. Not tested: multi-package systems,
suspend/resume and the error paths.

I also went through the diff. Core entries are only added, looked
up and removed from the cpuhp online/offline callbacks, which are
serialized. If rdmsr or create_core_attrs() fails after the entry
was added, create_core_data() takes it off the list again through
destroy_temp_data(). When the last online thread of a core goes
offline, coretemp_remove_core() does the same, so the list is empty
by the time coretemp_device_remove() frees pdata. The sysfs names
still come from cpu_core_id, so they don't change.

I used an AI assistant to build the module, write the test script
and walk me through the code. The test runs are mine, and I checked
the paths above in the diff myself.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
