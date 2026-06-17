//
//  ContentView.swift
//  BookList
//
//  Created by Praveen V on 17/06/26.
//

import SwiftUI

// MARK: - Model

struct Book: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let author: String
    let coverSystemImage: String
    let description: String

    static func == (lhs: Book, rhs: Book) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - Sample Data (Jenny Han Bibliography)

extension Book {
    static let sampleBooks: [Book] = [
        Book(
            title: "Shug",
            author: "Jenny Han",
            coverSystemImage: "book.closed.fill",
            description: "Jenny Han's debut novel follows Annemarie 'Shug' Wilcox through the awkward, emotional terrain of starting junior high, navigating shifting friendships, and seeing a childhood friend in a new light."
        ),
        Book(
            title: "Clara Lee and the Apple Pie Dream",
            author: "Jenny Han",
            coverSystemImage: "leaf.fill",
            description: "A middle-grade story about Clara Lee, a Korean American girl chasing a spot as the Apple Blossom Festival Queen, learning along the way about family, identity, and believing in herself."
        ),
        Book(
            title: "The Summer I Turned Pretty",
            author: "Jenny Han",
            coverSystemImage: "sun.max.fill",
            description: "Belly Conklin has spent every summer of her life at Cousins Beach, but this year feels different as old friendships shift into something more complicated with the Fisher brothers."
        ),
        Book(
            title: "It's Not Summer Without You",
            author: "Jenny Han",
            coverSystemImage: "sun.haze.fill",
            description: "The second Summer novel finds Belly grappling with grief and uncertainty as tragedy reshapes her bond with the Fisher family and forces her to reconsider where she truly belongs."
        ),
        Book(
            title: "We'll Always Have Summer",
            author: "Jenny Han",
            coverSystemImage: "sunset.fill",
            description: "The trilogy's conclusion brings Belly to a crossroads between her past and her future, as old feelings resurface right as she's preparing to make a life-changing decision."
        ),
        Book(
            title: "Burn for Burn",
            author: "Jenny Han & Siobhan Vivian",
            coverSystemImage: "flame.fill",
            description: "Three very different girls on a small island form an unlikely alliance to get revenge on the people who've wronged them, with consequences that quickly spiral out of control."
        ),
        Book(
            title: "Fire with Fire",
            author: "Jenny Han & Siobhan Vivian",
            coverSystemImage: "flame.circle.fill",
            description: "The girls' plans for payback escalate further in this sequel, as trust between them frays and the line between justice and cruelty grows harder to see."
        ),
        Book(
            title: "Ashes to Ashes",
            author: "Jenny Han & Siobhan Vivian",
            coverSystemImage: "wind",
            description: "The trilogy closes with secrets unraveling and the girls forced to face the true cost of the revenge they set in motion from the very beginning."
        ),
        Book(
            title: "To All the Boys I've Loved Before",
            author: "Jenny Han",
            coverSystemImage: "envelope.fill",
            description: "Lara Jean's secret letters to every boy she's ever loved are accidentally sent out, throwing her quiet life into chaos when one recipient is her older sister's ex-boyfriend."
        ),
        Book(
            title: "P.S. I Still Love You",
            author: "Jenny Han",
            coverSystemImage: "envelope.badge.fill",
            description: "Lara Jean's fake relationship with Peter Kavinsky starts feeling real, but a new letter resurfacing from her past threatens to complicate everything she thought she wanted."
        ),
        Book(
            title: "Always and Forever, Lara Jean",
            author: "Jenny Han",
            coverSystemImage: "graduationcap.fill",
            description: "As senior year winds down, Lara Jean must weigh her relationship with Peter against an unexpected future that could take her far from home."
        ),
        Book(
            title: "To All the Boys I've Loved Before: The Graphic Novel",
            author: "Jenny Han",
            coverSystemImage: "paintbrush.fill",
            description: "A graphic novel adaptation bringing Lara Jean's story of secret letters and unexpected love to life through illustrated panels."
        )
    ]
}

// MARK: - List View

struct BookListView: View {
    @State private var books: [Book] = Book.sampleBooks

    var body: some View {
        NavigationStack {
            List {
                ForEach(books) { book in
                    NavigationLink(value: book) {
                        BookRow(book: book)
                    }
                }
                .onDelete(perform: deleteBook)
            }
            .navigationTitle("Jenny Han Books")
            .navigationDestination(for: Book.self) { book in
                BookDetailView(book: book)
            }
            .toolbar {
                EditButton()
            }
        }
    }

    func deleteBook(at offsets: IndexSet) {
        books.remove(atOffsets: offsets)
    }
}

// MARK: - Row

struct BookRow: View {
    let book: Book

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: book.coverSystemImage)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 44, height: 44)
                .background(Color.pink)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 2) {
                Text(book.title)
                    .font(.headline)
                Text(book.author)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Detail View

struct BookDetailView: View {
    let book: Book

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(systemName: book.coverSystemImage)
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .frame(width: 140, height: 140)
                    .background(Color.pink)
                    .cornerRadius(16)
                    .padding(.top, 20)

                Text(book.title)
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)

                Text(book.author)
                    .font(.title3)
                    .foregroundColor(.secondary)

                Divider()
                    .padding(.vertical, 8)

                Text(book.description)
                    .font(.body)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.leading)
            }
            .padding()
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    BookListView()
}
