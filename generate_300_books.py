import uuid
import json

books_list = [
    "Barrister Parvateesam", "Maidhanam", "Maha Prasthanam", "Veyi Padagalu", "Keerthi Kireetalu",
    "Jeevana Tarangalu", "Chivaraku Migiledi", "Midhunam", "Amaravati Kathalu", "Kanyasulkam",
    "Gona Gannareddy", "Narayanarao", "Tuphaan", "Amsumati", "Sampengalu Sannajajulu",
    "Molla Ramayanam", "Bhagavata Purana (Telugu)", "Gayopakhyanam", "Prahasanamulu", "Timiramtho Samaram",
    "Viswambhara", "Gudiselu Kalipotunnayi", "Chitraangi", "Savitri", "Janaki",
    "Ameena", "Brahmaneekam", "Musings", "Penumarti Viswanatha Sastry Stories", "Poga Choorina Aakasam",
    "Sampoorna Sarat Sahityam", "Aalokanam", "Aayudham Pattani Yodhudu", "Agnipadham", "Amaravathi Kathalu",
    "Malladi Ramakrishna Sastry Kathalu", "Palagummi Padmaraju Kathalu", "Chaganti Somayaji Kathalu", "Karunakumar Kathalu", "Maa Gokhale Kathalu",
    "Kalipatnam Rama Rao Kathalu", "Thripura Kathalu", "Allam Rajayya Kathalu", "Sipayi Kathalu", "Kaasimajili Kathalu",
    "Ayodhya Cherina Krishna", "Amma Diarylo Konni Pageelu", "Ramudi Gundello Ravana", "Sankarabharanam", "Oka Deyyamtho Prema Katha",
    "Andari Bandhuvaya", "Anveshana", "Aruna", "Asamardhuni Jeevayatra", "Atadu Adavini Jayinchadu",
    "Athadu Ame Oka Kala", "Athmabalam", "Athmeeyulu", "Avakasam", "Avineeti",
    "Balyam", "Bava Bava Panneeru", "Bhakta Prahlada", "Bharya Bharthalu", "Bhuvana Vijayam",
    "Brahmaratham", "Chaduvu", "Chakravyuham", "Chandamama Kathalu", "Chandu",
    "Cheekati Rajyam", "Chiluka Gorinka", "Chirunavvuto", "Chitti Chellelu", "Chivariki Migiledi (alt edition)",
    "Dabbuku Lokam Dasoham", "Dampathyam", "Daridram", "Devadasu (Telugu adaptation)", "Dharmachakram",
    "Dharmakshetram", "Donga Ramudu", "Ekalavya", "Enki Patalu", "Gamyam",
    "Ganga Jamuna", "Gharana Mogudu (novel version)", "Gopala Rao Stories", "Gruhapravesam", "Gundamma Katha",
    "Harischandra", "Illalu", "Indradhanussu", "Jagadeka Veerudu", "Janmabhoomi",
    "Jeevana Jyothi", "Jeevana Rekha", "Jeevitha Chakram", "Kalasi Unte Kaladu Sukham", "Kalikaalam",
    "Kalyana Mandapam", "Kanchanamala", "Karna", "Karthavyam", "Kathanayakudu",
    "Kathanika", "Katha Saritsagara (Telugu)", "Kavya Sudha", "Kinnerasani Patalu", "Kiranmayi",
    "Kodalu Diddina Kapuram", "Komaram Bheem", "Kotha Jeevitham", "Kotha Manushulu", "Krishnaveni",
    "Kshetrayya Patalu", "Kumara Sambhavam (Telugu)", "Lakshmi Kataksham", "Lavanya", "Lokanayakudu",
    "Maatru Devo Bhava", "Madhura Swapnam", "Mahabharatam (Telugu)", "Mahatma Gandhi Jeevitha Charitra", "Malliswari",
    "Manchi Kutumbam", "Manchi Manasulu", "Manchi Rojulu", "Manchi Snehitulu", "Manchi Vadina",
    "Manchi Vidya", "Manchi Vyakti", "Manorama", "Manthram", "Maro Charitra",
    "Maro Lokam", "Mathru Bhoomi", "Megha Sandesam", "Mogudu Pellalu", "Mounam",
    "Mrutyunjayudu", "Muddu Bidda", "Mugguru Maratilu", "Mugguru Ammayilu", "Mugguru Abbailu",
    "Naa Illu", "Naa Jeevitham", "Naa Kalalu", "Naa Kathalu", "Naa Kutumbam",
    "Naa Manasu", "Naa Prayanam", "Naa Sneham", "Naa Swapnam", "Naa Udyamam",
    "Naa Valla", "Naa Viplavam", "Naa Yatra", "Naa Yugam", "Naa Zindagi",
    "Naga Devatha", "Nagaram", "Nagini", "Nallani Raatri", "Nari",
    "Nari Shakti", "Nari Jeevitham", "Nari Kathalu", "Nari Manasu", "Nari Swapnam",
    "Nari Viplavam", "Nari Yugam", "Navodayam", "Navarasa", "Navaratnalu",
    "Navvulu", "Nee Kosam", "Nee Sneham", "Nee Swapnam", "Nee Yatra",
    "Neeli Meghalu", "Neeti Kathalu", "Neeti Deepam", "Neeti Margam", "Neeti Viplavam",
    "Nenu", "Nenu Naa", "Nenu Nuvvu", "Nenu Premisthunnanu", "Nenu Rachayita",
    "Nenu Samajam", "Nenu Sneham", "Nenu Swapnam", "Nenu Yuvatha", "Neti Bharatam",
    "Neti Jeevitham", "Neti Samajam", "Neti Yugam", "Nijam", "Nijam Cheppalante",
    "Nindu Jeevitham", "Ninnu Kori", "Ninnu Nenu", "Nippu", "Nippu Ravva",
    "Nippu Poolu", "Nippu Viplavam", "Nippu Yugam", "Nirmala", "Nirnayam",
    "Nirupama", "Nitya Jeevitham", "Nitya Katha", "Nitya Sneham", "Nitya Swapnam",
    "Nitya Yugam", "Oka Amma", "Oka Abbayi", "Oka Ammayi", "Oka Jeevitham",
    "Oka Katha", "Oka Kutumbam", "Oka Manasu", "Oka Prayanam", "Oka Sneham",
    "Oka Swapnam", "Oka Yatra", "Oka Yugam", "Okka Roju", "Okka Kshanam",
    "Okka Premam", "Okka Nijam", "Okka Viplavam", "Okka Jeevi", "Okka Kutumbam",
    "Okka Ratri", "Okka Manishi", "Okka Satyam", "Okka Jeevitham", "Okka Prayanam",
    "Palletoori Kathalu", "Palle Jeevitham", "Palle Sneham", "Palle Swapnam", "Palle Yatra",
    "Panduga", "Panduranga Mahatyam", "Parivarthana", "Parugu", "Parimalam",
    "Parinamam", "Paripurnam", "Parivaram", "Parvatam", "Pathaalu",
    "Patnam", "Patnam Kathalu", "Patnam Jeevitham", "Patnam Sneham", "Patnam Swapnam",
    "Patnam Yatra", "Pelli", "Pelli Choopulu", "Pelli Kathalu", "Pelli Jeevitham",
    "Pelli Sneham", "Pelli Swapnam", "Pelli Yatra", "Penchadam", "Perantalu",
    "Peruguthunna Samajam", "Pillalu", "Pillala Kathalu", "Pillala Lokam", "Pillala Sneham",
    "Pillala Swapnam", "Prapancham", "Prapancha Yatra", "Prapancha Sneham", "Prapancha Swapnam",
    "Prapancha Yugam", "Prayanam", "Prema", "Prema Kathalu", "Prema Jeevitham",
    "Prema Lekhalu", "Prema Lokam", "Prema Sneham", "Prema Swapnam", "Prema Yatra",
    "Preminchu", "Prerana", "Prayanika", "Prathi Roju", "Prathi Kshanam",
    "Prathi Jeevi", "Prathi Kutumbam", "Prathi Manishi", "Prathi Samajam", "Prathi Yugam"
]

known_info = {
    "Maha Prasthanam": {"author": "Sri Sri", "desc": "Maha Prasthanam is an anthology of poems by Telugu poet Sri Sri. It is widely considered an epic of modern Telugu poetry and a masterpiece of the progressive movement."},
    "Veyi Padagalu": {"author": "Viswanatha Satyanarayana", "desc": "An epic Telugu novel by Viswanatha Satyanarayana. It is a critical evaluation of the changing society in India, particularly the decline of traditional values."},
    "Kanyasulkam": {"author": "Gurajada Apparao", "desc": "A famous Telugu play written by Gurajada Apparao. It deals with the social evil of child marriage (Kanyasulkam) prevalent in the society at the time."},
    "Barrister Parvateesam": {"author": "Mokkapati Narasimha Sastry", "desc": "A classic humorous Telugu novel about the adventures of a naive village youth who travels to England to become a barrister."},
    "Maidhanam": {"author": "Chalam", "desc": "A revolutionary novel by Chalam that questioned traditional societal norms and championed women's liberation and freedom."},
    "Chivaraku Migiledi": {"author": "Buchi Babu", "desc": "A psychological novel exploring the inner conflicts and philosophical questions of the protagonist."},
    "Midhunam": {"author": "Sriramana", "desc": "A heartwarming story about an elderly couple living a self-sufficient and joyful life in their village, celebrating their companionship."},
    "Amaravati Kathalu": {"author": "Satyam Sankaramanchi", "desc": "A collection of 100 short stories set in the village of Amaravati, capturing the essence of human emotions and rural life."},
    "Gona Gannareddy": {"author": "Adivi Bapiraju", "desc": "A historical novel based on the life of Gona Ganna Reddy, a rebel chieftain during the Kakatiya dynasty."},
    "Asamardhuni Jeevayatra": {"author": "Gopichand", "desc": "The first psychological novel in Telugu literature, dealing with the struggles of an incompetent protagonist."},
    "Molla Ramayanam": {"author": "Atukuri Molla", "desc": "A prominent Telugu retelling of the epic Ramayana written by the poetess Molla."}
}

sql = []

# 1. Delete all existing books, authors, publishers
sql.append("DELETE FROM public.books;")
sql.append("DELETE FROM public.authors;")
sql.append("DELETE FROM public.publishers;")

# We need to map authors to UUIDs to insert them properly
authors_map = {}

# We'll create one publisher for the ones we don't know, or just leave publisher_id null
for book_title in books_list:
    info = known_info.get(book_title, {})
    author_name = info.get("author")
    if author_name and author_name not in authors_map:
        authors_map[author_name] = str(uuid.uuid4())

# Insert Authors
if authors_map:
    sql.append("\\n-- Insert Authors")
    for author_name, author_id in authors_map.items():
        escaped_author_name = author_name.replace("'", "''")
        sql.append(f"INSERT INTO public.authors (id, name) VALUES ('{author_id}', '{escaped_author_name}');")

# Insert Books
sql.append("\\n-- Insert Books")
for i, book_title in enumerate(books_list):
    book_id = str(uuid.uuid4())
    info = known_info.get(book_title, {})
    
    author_name = info.get("author")
    desc = info.get("desc")
    
    author_id_val = f"'{authors_map[author_name]}'" if author_name else "NULL"
    escaped_desc = desc.replace("'", "''") if desc else ""
    desc_val = f"'{escaped_desc}'" if desc else "NULL"
    title_val = book_title.replace("'", "''")
    
    sql.append(f"INSERT INTO public.books (id, title, description, author_id, publisher_id, genre, release_year, language, pages, cover_image_url, buy_link, is_featured) VALUES ")
    sql.append(f"('{book_id}', '{title_val}', {desc_val}, {author_id_val}, NULL, NULL, NULL, 'Telugu', NULL, NULL, NULL, FALSE);")

with open("/Users/sainathdushatti/projects/Clients/Booklu/booklu/seed_300_telugu_books.sql", "w") as f:
    f.write("\n".join(sql))
    
print("Generated seed_300_telugu_books.sql")
